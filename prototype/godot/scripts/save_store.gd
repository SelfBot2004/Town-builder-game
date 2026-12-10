class_name SaveStore
extends RefCounted

const WorldModelScript = preload("res://scripts/world_model.gd")

static func _is_valid_world(data: Dictionary) -> bool:
	# A schema number alone is not proof of a usable save. Validate the full
	# authoritative world structure using the same contract as normal loading.
	var candidate = WorldModelScript.new()
	return candidate.load_data(data)

static func save_atomic(path: String, data: Dictionary) -> Error:
	return _save_atomic(path, data, "")

# Internal fault seam used by headless tests to stop at durable transaction
# boundaries. This simulates the on-disk state after interruption; it does not
# emulate actual kernel cache loss or device power failure.
static func _save_atomic(path: String, data: Dictionary, fault_stage: String = "") -> Error:
	if not _is_valid_world(data):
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
	if not _is_valid_world(value):
		return null
	return value
