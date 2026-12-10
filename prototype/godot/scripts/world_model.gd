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

func load_data(data: Dictionary) -> bool:
	if int(data.get("schema_version", -1)) != SCHEMA_VERSION:
		return false
	if not (data.get("cell_edits", {}) is Dictionary):
		return false
	if not (data.get("parcels", {}) is Dictionary):
		return false
	if not (data.get("road_nodes", {}) is Dictionary):
		return false
	if not (data.get("road_edges", {}) is Dictionary):
		return false
	world_seed = int(data.get("world_seed", 0))
	cell_edits = data.get("cell_edits", {}).duplicate(true)
	parcels = data.get("parcels", {}).duplicate(true)
	road_nodes = data.get("road_nodes", {}).duplicate(true)
	road_edges = data.get("road_edges", {}).duplicate(true)
	loaded_chunks.clear()
	return true
