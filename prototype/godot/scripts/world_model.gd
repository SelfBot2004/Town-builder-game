class_name WorldModel
extends RefCounted

const SCHEMA_VERSION := 1
const CHUNK_SIZE := 16

var world_seed: int = 240701
var cell_edits: Dictionary = {}
var parcels: Dictionary = {}
var road_nodes: Dictionary = {}
var road_edges: Dictionary = {}
# Loaded chunks are a disposable cache. They are never the owner of persistent data.
var loaded_chunks: Dictionary = {}

func world_to_chunk(cell: Vector2i) -> Vector2i:
	return Vector2i(
		floori(float(cell.x) / float(CHUNK_SIZE)),
		floori(float(cell.y) / float(CHUNK_SIZE))
	)

func chunk_key(chunk: Vector2i) -> String:
	return "%d:%d" % [chunk.x, chunk.y]

func stable_cell_id(cell: Vector2i) -> String:
	return "cell:%d:%d" % [cell.x, cell.y]

func terrain_value(cell: Vector2i) -> int:
	# Integer-only coordinate hash: terrain is independent of load order and frame rate.
	var value: int = (world_seed ^ (cell.x * 73856093) ^ (cell.y * 19349663)) & 0x7fffffff
	value = ((value ^ (value >> 13)) * 1274126177) & 0x7fffffff
	return value % 5

func get_cell(cell: Vector2i) -> int:
	var id := stable_cell_id(cell)
	if cell_edits.has(id):
		return int(cell_edits[id])
	return terrain_value(cell)

func set_cell_edit(cell: Vector2i, value: int) -> void:
	var id := stable_cell_id(cell)
	cell_edits[id] = value
	var key := chunk_key(world_to_chunk(cell))
	if loaded_chunks.has(key):
		loaded_chunks[key][id] = value

func load_chunk(chunk: Vector2i) -> Dictionary:
	var key := chunk_key(chunk)
	if loaded_chunks.has(key):
		return loaded_chunks[key]
	var cells: Dictionary = {}
	for y in range(chunk.y * CHUNK_SIZE, (chunk.y + 1) * CHUNK_SIZE):
		for x in range(chunk.x * CHUNK_SIZE, (chunk.x + 1) * CHUNK_SIZE):
			var cell := Vector2i(x, y)
			cells[stable_cell_id(cell)] = get_cell(cell)
	loaded_chunks[key] = cells
	return cells

func unload_chunk(chunk: Vector2i) -> void:
	loaded_chunks.erase(chunk_key(chunk))

func add_parcel(parcel_id: String, cells: Array) -> bool:
	if parcel_id.is_empty() or parcels.has(parcel_id) or cells.is_empty():
		return false
	var encoded_cells: Array = []
	for cell in cells:
		if not (cell is Vector2i):
			return false
		encoded_cells.append([cell.x, cell.y])
	parcels[parcel_id] = {"cells": encoded_cells}
	return true

func add_road_node(node_id: String, cell: Vector2i) -> bool:
	if node_id.is_empty() or road_nodes.has(node_id):
		return false
	road_nodes[node_id] = [cell.x, cell.y]
	return true

func add_road_edge(edge_id: String, from_id: String, to_id: String) -> bool:
	if edge_id.is_empty() or road_edges.has(edge_id):
		return false
	if from_id == to_id or not road_nodes.has(from_id) or not road_nodes.has(to_id):
		return false
	road_edges[edge_id] = {"from": from_id, "to": to_id}
	return true

func to_dict() -> Dictionary:
	return {
		"schema_version": SCHEMA_VERSION,
		"world_seed": world_seed,
		"cell_edits": cell_edits.duplicate(true),
		"parcels": parcels.duplicate(true),
		"road_nodes": road_nodes.duplicate(true),
		"road_edges": road_edges.duplicate(true)
	}

func _is_integer_number(value: Variant) -> bool:
	if typeof(value) == TYPE_INT:
		return true
	if typeof(value) != TYPE_FLOAT:
		return false
	var numeric_value: float = float(value)
	# JSON parsers may represent integral JSON numbers as floats. Accept only
	# finite, exactly integral values within the IEEE-754 exact integer range.
	return is_finite(numeric_value) and floor(numeric_value) == numeric_value and abs(numeric_value) <= 9007199254740991.0

func load_data(data: Dictionary) -> bool:
	# Validate and normalize the entire payload before mutating live state.
	# JSON numeric values may arrive as floats, so accept only exact integral
	# numbers and convert them back to integers in the authoritative model.
	if not _is_integer_number(data.get("schema_version", null)):
		return false
	if int(data["schema_version"]) != SCHEMA_VERSION:
		return false
	if not _is_integer_number(data.get("world_seed", null)):
		return false
	if not data.has("cell_edits") or not data.has("parcels"):
		return false
	if not data.has("road_nodes") or not data.has("road_edges"):
		return false

	var edits: Variant = data["cell_edits"]
	var parcel_data: Variant = data["parcels"]
	var node_data: Variant = data["road_nodes"]
	var edge_data: Variant = data["road_edges"]
	if not (edits is Dictionary) or not (parcel_data is Dictionary):
		return false
	if not (node_data is Dictionary) or not (edge_data is Dictionary):
		return false

	var normalized_edits: Dictionary = {}
	for cell_id in edits:
		if not (cell_id is String) or cell_id.is_empty():
			return false
		if not _is_integer_number(edits[cell_id]):
			return false
		normalized_edits[cell_id] = int(edits[cell_id])

	var normalized_parcels: Dictionary = {}
	for parcel_id in parcel_data:
		if not (parcel_id is String) or parcel_id.is_empty():
			return false
		var parcel: Variant = parcel_data[parcel_id]
		if not (parcel is Dictionary):
			return false
		var cells: Variant = parcel.get("cells", null)
		if not (cells is Array) or cells.is_empty():
			return false
		var normalized_cells: Array = []
		for encoded_cell in cells:
			if not (encoded_cell is Array) or encoded_cell.size() != 2:
				return false
			if not _is_integer_number(encoded_cell[0]) or not _is_integer_number(encoded_cell[1]):
				return false
			normalized_cells.append([int(encoded_cell[0]), int(encoded_cell[1])])
		normalized_parcels[parcel_id] = {"cells": normalized_cells}

	var normalized_nodes: Dictionary = {}
	for node_id in node_data:
		if not (node_id is String) or node_id.is_empty():
			return false
		var position: Variant = node_data[node_id]
		if not (position is Array) or position.size() != 2:
			return false
		if not _is_integer_number(position[0]) or not _is_integer_number(position[1]):
			return false
		normalized_nodes[node_id] = [int(position[0]), int(position[1])]

	var normalized_edges: Dictionary = {}
	for edge_id in edge_data:
		if not (edge_id is String) or edge_id.is_empty():
			return false
		var edge: Variant = edge_data[edge_id]
		if not (edge is Dictionary):
			return false
		var from_id: Variant = edge.get("from", null)
		var to_id: Variant = edge.get("to", null)
		if not (from_id is String) or not (to_id is String):
			return false
		if from_id == to_id or not normalized_nodes.has(from_id) or not normalized_nodes.has(to_id):
			return false
		normalized_edges[edge_id] = {"from": from_id, "to": to_id}

	world_seed = int(data["world_seed"])
	cell_edits = normalized_edits
	parcels = normalized_parcels
	road_nodes = normalized_nodes
	road_edges = normalized_edges
	loaded_chunks.clear()
	return true
