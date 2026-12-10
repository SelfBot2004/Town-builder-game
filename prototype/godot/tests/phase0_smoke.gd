extends SceneTree

const WorldModelScript = preload("res://scripts/world_model.gd")
const SimulationKernelScript = preload("res://scripts/simulation_kernel.gd")
const SaveStoreScript = preload("res://scripts/save_store.gd")

var failures: int = 0
var checks: int = 0

func _initialize() -> void:
	call_deferred("_run")

func _check(condition: bool, label: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error("FAIL: " + label)
	else:
		print("PASS: " + label)

func _run() -> void:
	var world := WorldModelScript.new()
	world.world_seed = 123456

	_check(world.world_to_chunk(Vector2i(-1, -1)) == Vector2i(-1, -1), "negative coordinates use floor-based chunk mapping")
	_check(world.world_to_chunk(Vector2i(16, 16)) == Vector2i(1, 1), "positive chunk boundary mapping")
	var terrain_a := world.terrain_value(Vector2i(31, -18))
	var terrain_b := world.terrain_value(Vector2i(31, -18))
	_check(terrain_a == terrain_b, "terrain generation is deterministic")

	var edited_cell := Vector2i(-1, -1)
	world.load_chunk(world.world_to_chunk(edited_cell))
	world.set_cell_edit(edited_cell, 99)
	world.unload_chunk(world.world_to_chunk(edited_cell))
	world.load_chunk(world.world_to_chunk(edited_cell))
	_check(world.get_cell(edited_cell) == 99, "cell edit survives chunk unload and reload")

	_check(world.add_parcel("parcel:alpha", [Vector2i(0, 0), Vector2i(1, 0)]), "stable parcel can be created")
	_check(not world.add_parcel("parcel:alpha", [Vector2i(2, 0)]), "duplicate parcel ID is rejected")
	_check(world.add_road_node("node:a", Vector2i(0, 0)), "road node can be created")
	_check(world.add_road_node("node:b", Vector2i(1, 0)), "second road node can be created")
	_check(world.add_road_edge("edge:a-b", "node:a", "node:b"), "road graph edge requires valid endpoint nodes")
	_check(not world.add_road_edge("edge:invalid", "node:a", "node:missing"), "invalid cross-reference is rejected")

	var restored := WorldModelScript.new()
	_check(restored.load_data(world.to_dict()), "world schema round-trip loads")
	_check(restored.get_cell(edited_cell) == 99, "persistent edits survive world serialization")
	_check(restored.parcels.has("parcel:alpha") and restored.road_edges.has("edge:a-b"), "parcel and road references survive serialization")

	var sim := SimulationKernelScript.new()
	_check(sim.apply_treasury_delta("command:seed-grant", 25), "first command is applied")
	_check(sim.apply_treasury_delta("command:seed-grant", 25), "duplicate command is acknowledged")
	_check(sim.treasury == 25, "duplicate command cannot duplicate treasury")
	sim.advance_tick()
	_check(sim.snapshot().tick_index == 1, "logical tick advances independently of rendering")

	var save_path := "user://phase0_smoke_world.json"
	var first_data := world.to_dict()
	_check(SaveStoreScript.save_atomic(save_path, first_data) == OK, "first atomic save succeeds")
	var second_world := WorldModelScript.new()
	second_world.world_seed = 999
	_check(SaveStoreScript.save_atomic(save_path, second_world.to_dict()) == OK, "second save rotates backup")
	var file := FileAccess.open(save_path, FileAccess.WRITE)
	if file != null:
		file.store_string("{broken json")
		file.flush()
	file = null
	var recovered := SaveStoreScript.load_best(save_path)
	_check(recovered.ok and recovered.source == "backup", "corrupt primary recovers from last known-good backup")
	_check(int(recovered.data.world_seed) == 123456, "backup contains previous committed world")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(save_path))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(save_path + ".bak"))

	print("Phase 0 smoke tests: %d checks, %d failures" % [checks, failures])
	quit(1 if failures > 0 else 0)
