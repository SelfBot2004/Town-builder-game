class_name SimulationEventJournal
extends RefCounted

const SNAPSHOT_VERSION := 1

var events: Array = []
var event_ids: Dictionary = {}

func append_treasury_delta(event_id: String, tick_index: int, amount: int) -> bool:
	return append_event(event_id, tick_index, "treasury_delta", {"amount": amount})

func append_event(event_id: String, tick_index: int, event_type: String, payload: Dictionary) -> bool:
	if event_id.is_empty() or tick_index < 0 or event_type.is_empty():
		return false
	if event_type != "treasury_delta" or not _is_integer_number(payload.get("amount", null)):
		return false
	var normalized_payload := {"amount": int(payload["amount"])}
	if event_ids.has(event_id):
		var existing: Dictionary = event_ids[event_id]
		return int(existing.tick_index) == tick_index and str(existing.event_type) == event_type and existing.payload == normalized_payload
	if not events.is_empty() and tick_index < int(events.back().tick_index):
		return false
	var record := {
		"sequence": events.size() + 1,
		"event_id": event_id,
		"tick_index": tick_index,
		"event_type": event_type,
		"payload": normalized_payload
	}
	events.append(record)
	event_ids[event_id] = record
	return true

func replay_into(kernel: SimulationKernel, cursor_sequence: int, maximum_events: int) -> int:
	if maximum_events <= 0 or cursor_sequence < 0 or cursor_sequence > events.size():
		return -1
	var end_sequence: int = mini(events.size(), cursor_sequence + maximum_events)
	# Preflight the whole batch before mutating the kernel, so an unsupported or
	# conflicting event cannot leave a half-applied batch with an unchanged cursor.
	for index in range(cursor_sequence, end_sequence):
		var record: Dictionary = events[index]
		if int(record.tick_index) > kernel.tick_index:
			return -1
		if str(record.event_type) != "treasury_delta":
			return -1
		if not kernel.can_apply_treasury_delta(str(record.event_id), int(record.payload.amount)):
			return -1
	for index in range(cursor_sequence, end_sequence):
		var record: Dictionary = events[index]
		if not kernel.apply_treasury_delta(str(record.event_id), int(record.payload.amount)):
			return -1
	return end_sequence - cursor_sequence

func snapshot() -> Dictionary:
	return {
		"schema_version": SNAPSHOT_VERSION,
		"last_sequence": events.size(),
		"events": events.duplicate(true)
	}

func _is_integer_number(value: Variant) -> bool:
	if typeof(value) == TYPE_INT:
		return true
	if typeof(value) != TYPE_FLOAT:
		return false
	var numeric_value: float = float(value)
	return is_finite(numeric_value) and floor(numeric_value) == numeric_value and abs(numeric_value) <= 9007199254740991.0

func load_snapshot(data: Dictionary) -> bool:
	if not _is_integer_number(data.get("schema_version", null)) or int(data["schema_version"]) != SNAPSHOT_VERSION:
		return false
	if not _is_integer_number(data.get("last_sequence", null)):
		return false
	var raw_events: Variant = data.get("events", null)
	if not (raw_events is Array) or int(data["last_sequence"]) != raw_events.size():
		return false

	var normalized_events: Array = []
	var normalized_ids: Dictionary = {}
	var previous_tick: int = 0
	for index in range(raw_events.size()):
		var raw_record: Variant = raw_events[index]
		if not (raw_record is Dictionary):
			return false
		var sequence: Variant = raw_record.get("sequence", null)
		var event_id: Variant = raw_record.get("event_id", null)
		var tick_index: Variant = raw_record.get("tick_index", null)
		var event_type: Variant = raw_record.get("event_type", null)
		var payload: Variant = raw_record.get("payload", null)
		if not _is_integer_number(sequence) or int(sequence) != index + 1:
			return false
		if not (event_id is String) or event_id.is_empty() or normalized_ids.has(event_id):
			return false
		if not _is_integer_number(tick_index) or int(tick_index) < previous_tick:
			return false
		if event_type != "treasury_delta" or not (payload is Dictionary):
			return false
		if not _is_integer_number(payload.get("amount", null)):
			return false
		var normalized_record := {
			"sequence": index + 1,
			"event_id": event_id,
			"tick_index": int(tick_index),
			"event_type": event_type,
			"payload": {"amount": int(payload["amount"])}
		}
		normalized_events.append(normalized_record)
		normalized_ids[event_id] = normalized_record
		previous_tick = int(tick_index)

	events = normalized_events
	event_ids = normalized_ids
	return true

func is_checkpoint_consistent(kernel: SimulationKernel, cursor_sequence: int) -> bool:
	if cursor_sequence < 0 or cursor_sequence > events.size():
		return false
	for index in range(cursor_sequence):
		var record: Dictionary = events[index]
		if int(record.tick_index) > kernel.tick_index:
			return false
		var event_id: String = str(record.event_id)
		var amount: int = int(record.payload.amount)
		if not kernel.can_apply_treasury_delta(event_id, amount):
			return false
		if not kernel.applied_command_ids.has(event_id):
			return false
	return true
