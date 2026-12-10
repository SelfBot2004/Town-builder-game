class_name SaveStore
extends RefCounted

const WorldModelScript = preload("res://scripts/world_model.gd")

static func save_atomic(path: String, data: Dictionary) -> Error:
	var temp_path := path + ".tmp"
	var backup_path := path + ".bak"
	var file := FileAccess.open(temp_path, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify(data))
	file.flush()
	file.close()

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

	var replace_error := DirAccess.rename_absolute(absolute_temp, absolute_path)
	if replace_error != OK:
		if FileAccess.file_exists(backup_path) and not FileAccess.file_exists(path):
			DirAccess.rename_absolute(absolute_backup, absolute_path)
		return replace_error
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
	if int(value.get("schema_version", -1)) != WorldModelScript.SCHEMA_VERSION:
		return null
	return value
