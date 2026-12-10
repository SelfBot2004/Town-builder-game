class_name SaveStore
extends RefCounted

const WorldModelScript = preload("res://scripts/world_model.gd")
const SimulationKernelScript = preload("res://scripts/simulation_kernel.gd")
const OfflineCatchUpScript = preload("res://scripts/offline_catch_up.gd")
const TrustedClockScript = preload("res://scripts/trusted_clock.gd")
const SimulationEventJournalScript = preload("res://scripts/simulation_event_journal.gd")
const GAME_SAVE_FORMAT_VERSION := 1

static func _is_valid_world(data: Dictionary) -> bool:
	var candidate = WorldModelScript.new()
	return candidate.load_data(data)

static func _is_valid_simulation(data: Dictionary) -> bool:
	var candidate = SimulationKernelScript.new()
	return candidate.load_snapshot(data)

static func _is_valid_payload(data: Dictionary) -> bool:
	# Keep accepting the original world-only prototype format as a legacy save.
	# New game saves wrap world and simulation state in one atomic envelope.
	if not data.has("save_format_version"):
		return _is_valid_world(data)
	if not WorldModelScript.new()._is_integer_number(data.get("save_format_version", null)):
		return false
	if int(data["save_format_version"]) != GAME_SAVE_FORMAT_VERSION:
		return false
	var world_data: Variant = data.get("world", null)
	var simulation_data: Variant = data.get("simulation", null)
	if not (world_data is Dictionary) or not (simulation_data is Dictionary):
		return false
	if not _is_valid_world(world_data) or not _is_valid_simulation(simulation_data):
		return false
	if data.has("offline_catchup"):
		var offline_data: Variant = data["offline_catchup"]
		if not (offline_data is Dictionary) or not OfflineCatchUpScript.new().load_snapshot(offline_data):
			return false
	if data.has("trusted_clock"):
		var clock_data: Variant = data["trusted_clock"]
		if not (clock_data is Dictionary) or not TrustedClockScript.new().load_snapshot(clock_data):
			return false
	if data.has("event_journal"):
		var journal_data: Variant = data["event_journal"]
		if not (journal_data is Dictionary) or not SimulationEventJournalScript.new().load_snapshot(journal_data):
			return false
		if not WorldModelScript.new()._is_integer_number(data.get("event_cursor", null)):
			return false
		var cursor_sequence := int(data["event_cursor"])
		if cursor_sequence < 0 or cursor_sequence > int(journal_data["last_sequence"]):
			return false
		var kernel_candidate = SimulationKernelScript.new()
		if not kernel_candidate.load_snapshot(simulation_data):
			return false
		var journal_candidate = SimulationEventJournalScript.new()
		if not journal_candidate.load_snapshot(journal_data):
			return false
		if not journal_candidate.is_checkpoint_consistent(kernel_candidate, cursor_sequence):
			return false
	elif data.has("event_cursor"):
		return false
	return true

static func save_game_state(
	path: String,
	world_data: Dictionary,
	simulation_data: Dictionary,
	offline_catchup_data: Dictionary = {},
	trusted_clock_data: Dictionary = {},
	event_journal_data: Dictionary = {},
	event_cursor: int = 0
) -> Error:
	var envelope := {
		"save_format_version": GAME_SAVE_FORMAT_VERSION,
		"world": world_data.duplicate(true),
		"simulation": simulation_data.duplicate(true)
	}
	if not offline_catchup_data.is_empty():
		envelope["offline_catchup"] = offline_catchup_data.duplicate(true)
	if not trusted_clock_data.is_empty():
		envelope["trusted_clock"] = trusted_clock_data.duplicate(true)
	if not event_journal_data.is_empty():
		envelope["event_journal"] = event_journal_data.duplicate(true)
		envelope["event_cursor"] = event_cursor
	elif event_cursor != 0:
		return ERR_INVALID_DATA
	return _save_atomic(path, envelope, "")

static func load_game_state(path: String) -> Dictionary:
	var loaded := load_best(path)
	if not loaded.ok:
		return loaded
	var payload: Dictionary = loaded.data
	if payload.has("save_format_version"):
		return {
			"ok": true,
			"source": loaded.source,
			"world": payload["world"],
			"simulation": payload["simulation"],
			"offline_catchup": payload.get("offline_catchup", {}),
			"trusted_clock": payload.get("trusted_clock", TrustedClockScript.new().snapshot()),
			"event_journal": payload.get("event_journal", SimulationEventJournalScript.new().snapshot()),
			"event_cursor": int(payload.get("event_cursor", 0)),
			"legacy_world_only": false
		}
	# Legacy Phase 0 saves had no simulation state. Preserve the world and
	# initialize an empty kernel snapshot; the caller can save the new envelope.
	var empty_simulation = SimulationKernelScript.new()
	var empty_journal = SimulationEventJournalScript.new()
	return {
		"ok": true,
		"source": loaded.source,
		"world": payload,
		"simulation": empty_simulation.snapshot(),
		"offline_catchup": {},
		"trusted_clock": TrustedClockScript.new().snapshot(),
		"event_journal": empty_journal.snapshot(),
		"event_cursor": 0,
		"legacy_world_only": true
	}

static func save_atomic(path: String, data: Dictionary) -> Error:
	return _save_atomic(path, data, "")

# Internal fault seam used by headless tests to stop at transaction boundaries.
# This simulates an on-disk state; it does not emulate kernel cache loss/power failure.
static func _save_atomic(path: String, data: Dictionary, fault_stage: String = "") -> Error:
	if not _is_valid_payload(data):
		return ERR_INVALID_DATA

	var temp_path := path + ".tmp"
	var backup_path := path + ".bak"
	var file := FileAccess.open(temp_path, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	if fault_stage == "after_temp_open":
		file.close()
		return FAILED

	file.store_string(JSON.stringify(data))
	file.flush()
	var write_error := file.get_error()
	file.close()
	if write_error != OK:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(temp_path))
		return write_error
	if fault_stage == "after_temp_flush":
		return FAILED

	var absolute_path := ProjectSettings.globalize_path(path)
	var absolute_temp := ProjectSettings.globalize_path(temp_path)
	var absolute_backup := ProjectSettings.globalize_path(backup_path)

	if FileAccess.file_exists(path):
		if FileAccess.file_exists(backup_path):
			var remove_error := DirAccess.remove_absolute(absolute_backup)
			if remove_error != OK:
				return remove_error
		var backup_error := DirAccess.rename_absolute(absolute_path, absolute_backup)
		if backup_error != OK:
			return backup_error
	if fault_stage == "after_backup_rotation":
		return FAILED

	var replace_error := DirAccess.rename_absolute(absolute_temp, absolute_path)
	if replace_error != OK:
		if FileAccess.file_exists(backup_path) and not FileAccess.file_exists(path):
			DirAccess.rename_absolute(absolute_backup, absolute_path)
		return replace_error
	if fault_stage == "after_primary_commit":
		return FAILED
	return OK

static func load_best(path: String) -> Dictionary:
	var primary: Variant = _read_valid(path)
	if primary != null:
		return {"ok": true, "data": primary, "source": "primary"}
	var backup: Variant = _read_valid(path + ".bak")
	if backup != null:
		return {"ok": true, "data": backup, "source": "backup"}
	return {"ok": false, "data": {}, "source": "none"}

static func _read_valid(path: String) -> Variant:
	if not FileAccess.file_exists(path):
		return null
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return null
	var contents := file.get_as_text()
	file.close()
	var parser := JSON.new()
	if parser.parse(contents) != OK:
		return null
	var value: Variant = parser.data
	if not (value is Dictionary):
		return null
	if not _is_valid_payload(value):
		return null
	return value
