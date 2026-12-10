class_name OfflineCatchUp
extends RefCounted

const SNAPSHOT_VERSION := 1

var base_tick: int = 0
var target_ticks: int = 0
var processed_ticks: int = 0
var saved_timestamp: int = 0
var observed_timestamp: int = 0
var trusted_timestamp: int = 0
var tick_seconds: int = 1
var max_elapsed_seconds: int = 1
var elapsed_seconds: int = 0
var carry_in_seconds: int = 0
var carry_out_seconds: int = 0
var capped: bool = false
var clock_rollback: bool = false
var complete: bool = true

func begin(
	kernel: SimulationKernel,
	previous_timestamp: int,
	current_timestamp: int,
	seconds_per_tick: int,
	maximum_elapsed_seconds: int,
	carry_seconds: int = 0
) -> bool:
	if seconds_per_tick <= 0 or maximum_elapsed_seconds <= 0:
		return false
	if carry_seconds < 0 or carry_seconds >= seconds_per_tick:
		return false
	if previous_timestamp < 0 or current_timestamp < 0 or kernel.tick_index < 0:
		return false

	var rollback := current_timestamp < previous_timestamp
	var raw_elapsed: int = 0 if rollback else current_timestamp - previous_timestamp
	var was_capped := raw_elapsed > maximum_elapsed_seconds
	var bounded_elapsed: int = mini(raw_elapsed, maximum_elapsed_seconds)
	var accumulated_seconds: int = carry_seconds if rollback else bounded_elapsed + carry_seconds
	var calculated_ticks: int = accumulated_seconds / seconds_per_tick
	var calculated_carry: int = accumulated_seconds % seconds_per_tick

	base_tick = kernel.tick_index
	target_ticks = calculated_ticks
	processed_ticks = 0
	saved_timestamp = previous_timestamp
	observed_timestamp = current_timestamp
	trusted_timestamp = previous_timestamp
	tick_seconds = seconds_per_tick
	max_elapsed_seconds = maximum_elapsed_seconds
	elapsed_seconds = bounded_elapsed
	carry_in_seconds = carry_seconds
	carry_out_seconds = calculated_carry
	capped = was_capped
	clock_rollback = rollback
	complete = calculated_ticks == 0
	if complete and not rollback:
		trusted_timestamp = current_timestamp
	return true

func process_batch(kernel: SimulationKernel, maximum_ticks: int) -> int:
	if maximum_ticks <= 0:
		return -1
	if complete:
		return 0
	if kernel.tick_index != base_tick + processed_ticks:
		return -1

	var batch_size: int = mini(maximum_ticks, target_ticks - processed_ticks)
	for _index in range(batch_size):
		kernel.advance_tick()
	processed_ticks += batch_size
	if processed_ticks == target_ticks:
		complete = true
		if not clock_rollback:
			trusted_timestamp = observed_timestamp
	return batch_size

func snapshot() -> Dictionary:
	return {
		"schema_version": SNAPSHOT_VERSION,
		"base_tick": base_tick,
		"target_ticks": target_ticks,
		"processed_ticks": processed_ticks,
		"saved_timestamp": saved_timestamp,
		"observed_timestamp": observed_timestamp,
		"trusted_timestamp": trusted_timestamp,
		"tick_seconds": tick_seconds,
		"max_elapsed_seconds": max_elapsed_seconds,
		"elapsed_seconds": elapsed_seconds,
		"carry_in_seconds": carry_in_seconds,
		"carry_out_seconds": carry_out_seconds,
		"capped": capped,
		"clock_rollback": clock_rollback,
		"complete": complete
	}

func _is_integer_number(value: Variant) -> bool:
	if typeof(value) == TYPE_INT:
		return true
	if typeof(value) != TYPE_FLOAT:
		return false
	var numeric_value: float = float(value)
	return is_finite(numeric_value) and floor(numeric_value) == numeric_value and abs(numeric_value) <= 9007199254740991.0

func load_snapshot(data: Dictionary) -> bool:
	# Validate the entire cursor before mutating it.
	var integer_fields := [
		"schema_version", "base_tick", "target_ticks", "processed_ticks",
		"saved_timestamp", "observed_timestamp", "trusted_timestamp",
		"tick_seconds", "max_elapsed_seconds", "elapsed_seconds",
		"carry_in_seconds", "carry_out_seconds"
	]
	for field in integer_fields:
		if not _is_integer_number(data.get(field, null)):
			return false
	if int(data["schema_version"]) != SNAPSHOT_VERSION:
		return false
	if typeof(data.get("capped", null)) != TYPE_BOOL:
		return false
	if typeof(data.get("clock_rollback", null)) != TYPE_BOOL:
		return false
	if typeof(data.get("complete", null)) != TYPE_BOOL:
		return false

	var candidate_base := int(data["base_tick"])
	var candidate_target := int(data["target_ticks"])
	var candidate_processed := int(data["processed_ticks"])
	var candidate_saved := int(data["saved_timestamp"])
	var candidate_observed := int(data["observed_timestamp"])
	var candidate_trusted := int(data["trusted_timestamp"])
	var candidate_tick_seconds := int(data["tick_seconds"])
	var candidate_max_elapsed := int(data["max_elapsed_seconds"])
	var candidate_elapsed := int(data["elapsed_seconds"])
	var candidate_carry_in := int(data["carry_in_seconds"])
	var candidate_carry_out := int(data["carry_out_seconds"])
	var candidate_rollback: bool = data["clock_rollback"]
	var candidate_complete: bool = data["complete"]

	if candidate_base < 0 or candidate_target < 0 or candidate_processed < 0 or candidate_processed > candidate_target:
		return false
	if candidate_saved < 0 or candidate_observed < 0 or candidate_trusted < 0:
		return false
	if candidate_tick_seconds <= 0 or candidate_max_elapsed <= 0:
		return false
	if candidate_elapsed < 0 or candidate_elapsed > candidate_max_elapsed:
		return false
	if candidate_carry_in < 0 or candidate_carry_in >= candidate_tick_seconds:
		return false
	if candidate_carry_out < 0 or candidate_carry_out >= candidate_tick_seconds:
		return false
	if candidate_complete != (candidate_processed == candidate_target):
		return false
	if candidate_rollback:
		if candidate_observed >= candidate_saved or candidate_target != 0 or not candidate_complete:
			return false
		if candidate_elapsed != 0 or candidate_carry_out != candidate_carry_in:
			return false
		if candidate_trusted != candidate_saved or bool(data["capped"]):
			return false
	else:
		if candidate_observed < candidate_saved:
			return false
		var raw_elapsed: int = candidate_observed - candidate_saved
		var expected_capped: bool = raw_elapsed > candidate_max_elapsed
		var expected_elapsed: int = mini(raw_elapsed, candidate_max_elapsed)
		var expected_total: int = expected_elapsed + candidate_carry_in
		var expected_ticks: int = floori(float(expected_total) / float(candidate_tick_seconds))
		var expected_carry: int = expected_total % candidate_tick_seconds
		if bool(data["capped"]) != expected_capped or candidate_elapsed != expected_elapsed:
			return false
		if candidate_target != expected_ticks or candidate_carry_out != expected_carry:
			return false
		if candidate_complete and candidate_trusted != candidate_observed:
			return false
		if not candidate_complete and candidate_trusted != candidate_saved:
			return false

	base_tick = candidate_base
	target_ticks = candidate_target
	processed_ticks = candidate_processed
	saved_timestamp = candidate_saved
	observed_timestamp = candidate_observed
	trusted_timestamp = candidate_trusted
	tick_seconds = candidate_tick_seconds
	max_elapsed_seconds = candidate_max_elapsed
	elapsed_seconds = candidate_elapsed
	carry_in_seconds = candidate_carry_in
	carry_out_seconds = candidate_carry_out
	capped = data["capped"]
	clock_rollback = candidate_rollback
	complete = candidate_complete
	return true
