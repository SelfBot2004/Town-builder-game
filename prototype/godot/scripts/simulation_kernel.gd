class_name SimulationKernel
extends RefCounted

const SNAPSHOT_VERSION := 1

var tick_index: int = 0
var treasury: int = 0
# Command IDs map to their immutable payload amount. This is the deduplication
# ledger for the current kernel state; snapshots preserve it across restoration.
var applied_command_ids: Dictionary = {}

func can_apply_treasury_delta(command_id: String, amount: int) -> bool:
	if command_id.is_empty():
		return false
	if applied_command_ids.has(command_id):
		return int(applied_command_ids[command_id]) == amount
	return true

func apply_treasury_delta(command_id: String, amount: int) -> bool:
	if not can_apply_treasury_delta(command_id, amount):
		return false
	if applied_command_ids.has(command_id):
		return true
	applied_command_ids[command_id] = amount
	treasury += amount
	return true

func advance_tick() -> void:
	tick_index += 1

func snapshot() -> Dictionary:
	var command_ids: Array = applied_command_ids.keys()
	command_ids.sort()
	var applied_commands: Array = []
	for command_id in command_ids:
		applied_commands.append({
			"id": command_id,
			"amount": int(applied_command_ids[command_id])
		})
	return {
		"schema_version": SNAPSHOT_VERSION,
		"tick_index": tick_index,
		"treasury": treasury,
		"applied_commands": applied_commands
	}

func _is_integer_number(value: Variant) -> bool:
	if typeof(value) == TYPE_INT:
		return true
	if typeof(value) != TYPE_FLOAT:
		return false
	var numeric_value: float = float(value)
	return is_finite(numeric_value) and floor(numeric_value) == numeric_value and abs(numeric_value) <= 9007199254740991.0

func load_snapshot(data: Dictionary) -> bool:
	# Validate the entire snapshot before changing live simulation state.
	if not _is_integer_number(data.get("schema_version", null)):
		return false
	if int(data["schema_version"]) != SNAPSHOT_VERSION:
		return false
	if not _is_integer_number(data.get("tick_index", null)) or int(data["tick_index"]) < 0:
		return false
	if not _is_integer_number(data.get("treasury", null)):
		return false
	var commands: Variant = data.get("applied_commands", null)
	if not (commands is Array):
		return false

	var normalized_commands: Dictionary = {}
	for record in commands:
		if not (record is Dictionary):
			return false
		var command_id: Variant = record.get("id", null)
		var amount: Variant = record.get("amount", null)
		if not (command_id is String) or command_id.is_empty():
			return false
		if normalized_commands.has(command_id) or not _is_integer_number(amount):
			return false
		normalized_commands[command_id] = int(amount)

	tick_index = int(data["tick_index"])
	treasury = int(data["treasury"])
	applied_command_ids = normalized_commands
	return true
