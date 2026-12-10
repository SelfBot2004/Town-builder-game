class_name SimulationKernel
extends RefCounted

var tick_index: int = 0
var treasury: int = 0
var applied_command_ids: Dictionary = {}

func apply_treasury_delta(command_id: String, amount: int) -> bool:
	if command_id.is_empty():
		return false
	# Repeated delivery is an acknowledged no-op, not a second transaction.
	if applied_command_ids.has(command_id):
		# A command ID identifies one immutable payload. Replays are safe, but
		# reusing an ID for a different amount is a conflict, not a duplicate.
		return int(applied_command_ids[command_id]) == amount
	applied_command_ids[command_id] = amount
	treasury += amount
	return true

func advance_tick() -> void:
	tick_index += 1

func snapshot() -> Dictionary:
	var command_ids: Array = applied_command_ids.keys()
	command_ids.sort()
	return {
		"tick_index": tick_index,
		"treasury": treasury,
		"applied_command_ids": command_ids
	}
