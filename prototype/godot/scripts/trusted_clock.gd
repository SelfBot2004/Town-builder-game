class_name TrustedClock
extends RefCounted

const SNAPSHOT_VERSION := 1
const MILLISECONDS_PER_SECOND := 1000

var trusted_unix_seconds: int = 0
var carry_milliseconds: int = 0
var active: bool = false
var last_monotonic_msec: int = -1

# Runtime adapters are isolated here; deterministic tests use injected-value methods below.
func plan_system_offline_window(maximum_elapsed_seconds: int) -> Dictionary:
	return plan_offline_window(int(Time.get_unix_time_from_system()), maximum_elapsed_seconds)

func activate_system_session(plan: Dictionary, catchup_complete: bool) -> bool:
	return activate_session(plan, int(Time.get_ticks_msec()), catchup_complete)

func sample_system_active_elapsed() -> int:
	return sample_active_elapsed(int(Time.get_ticks_msec()))

func plan_offline_window(observed_wall_seconds: int, maximum_elapsed_seconds: int) -> Dictionary:
	if observed_wall_seconds < 0 or maximum_elapsed_seconds <= 0:
		return {"ok": false}
	var rollback := observed_wall_seconds < trusted_unix_seconds
	var raw_elapsed: int = 0 if rollback else observed_wall_seconds - trusted_unix_seconds
	var capped := raw_elapsed > maximum_elapsed_seconds
	return {
		"ok": true,
		"elapsed_seconds": 0 if rollback else mini(raw_elapsed, maximum_elapsed_seconds),
		"capped": capped,
		"clock_rollback": rollback,
		"observed_wall_seconds": observed_wall_seconds,
		"trusted_unix_seconds": trusted_unix_seconds,
		"maximum_elapsed_seconds": maximum_elapsed_seconds
	}

func activate_session(plan: Dictionary, monotonic_now_msec: int, catchup_complete: bool) -> bool:
	if active or monotonic_now_msec < 0 or not catchup_complete:
		return false
	if not bool(plan.get("ok", false)):
		return false
	var observed: Variant = plan.get("observed_wall_seconds", null)
	var previous_trusted: Variant = plan.get("trusted_unix_seconds", null)
	var elapsed: Variant = plan.get("elapsed_seconds", null)
	var maximum: Variant = plan.get("maximum_elapsed_seconds", null)
	if not _is_integer_number(observed) or not _is_integer_number(previous_trusted):
		return false
	if not _is_integer_number(elapsed) or not _is_integer_number(maximum):
		return false
	if typeof(plan.get("capped", null)) != TYPE_BOOL or typeof(plan.get("clock_rollback", null)) != TYPE_BOOL:
		return false
	if int(previous_trusted) != trusted_unix_seconds or int(maximum) <= 0:
		return false
	var rollback: bool = plan["clock_rollback"]
	if rollback:
		if int(observed) >= trusted_unix_seconds or int(elapsed) != 0 or bool(plan["capped"]):
			return false
	else:
		if int(observed) < trusted_unix_seconds:
			return false
		var raw_elapsed: int = int(observed) - trusted_unix_seconds
		if bool(plan["capped"]) != (raw_elapsed > int(maximum)):
			return false
		if int(elapsed) != mini(raw_elapsed, int(maximum)):
			return false

	if not rollback:
		trusted_unix_seconds = int(observed)
	last_monotonic_msec = monotonic_now_msec
	active = true
	return true

func sample_active_elapsed(monotonic_now_msec: int) -> int:
	if not active or monotonic_now_msec < last_monotonic_msec:
		return -1
	var delta_milliseconds: int = monotonic_now_msec - last_monotonic_msec
	var accumulated_milliseconds: int = delta_milliseconds + carry_milliseconds
	var elapsed_seconds: int = floori(float(accumulated_milliseconds) / float(MILLISECONDS_PER_SECOND))
	carry_milliseconds = accumulated_milliseconds % MILLISECONDS_PER_SECOND
	trusted_unix_seconds += elapsed_seconds
	last_monotonic_msec = monotonic_now_msec
	return elapsed_seconds

func end_session() -> void:
	active = false
	last_monotonic_msec = -1

func snapshot() -> Dictionary:
	return {
		"schema_version": SNAPSHOT_VERSION,
		"trusted_unix_seconds": trusted_unix_seconds,
		"carry_milliseconds": carry_milliseconds
	}

func _is_integer_number(value: Variant) -> bool:
	if typeof(value) == TYPE_INT:
		return true
	if typeof(value) != TYPE_FLOAT:
		return false
	var numeric_value: float = float(value)
	return is_finite(numeric_value) and floor(numeric_value) == numeric_value and abs(numeric_value) <= 9007199254740991.0

func load_snapshot(data: Dictionary) -> bool:
	if not _is_integer_number(data.get("schema_version", null)):
		return false
	if int(data["schema_version"]) != SNAPSHOT_VERSION:
		return false
	if not _is_integer_number(data.get("trusted_unix_seconds", null)):
		return false
	if not _is_integer_number(data.get("carry_milliseconds", null)):
		return false
	var timestamp := int(data["trusted_unix_seconds"])
	var carry := int(data["carry_milliseconds"])
	if timestamp < 0 or carry < 0 or carry >= MILLISECONDS_PER_SECOND:
		return false
	trusted_unix_seconds = timestamp
	carry_milliseconds = carry
	active = false
	last_monotonic_msec = -1
	return true
