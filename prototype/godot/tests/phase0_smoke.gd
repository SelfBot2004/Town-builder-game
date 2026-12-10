extends SceneTree

const WorldModelScript = preload("res://scripts/world_model.gd")
const SimulationKernelScript = preload("res://scripts/simulation_kernel.gd")
const SaveStoreScript = preload("res://scripts/save_store.gd")

var failures: int = 0
var checks: int = 0

func _initialize() -> void:
	_run()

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
	_check(world.world_to_chunk(Vector2i(-16, -16)) == Vector2i(-1, -1), "negative exact chunk boundary maps to owning chunk")
	_check(world.world_to_chunk(Vector2i(-17, -17)) == Vector2i(-2, -2), "negative coordinate beyond chunk boundary maps correctly")
	_check(world.world_to_chunk(Vector2i(15, 15)) == Vector2i(0, 0), "positive coordinate before chunk boundary maps correctly")
	_check(world.world_to_chunk(Vector2i(16, 16)) == Vector2i(1, 1), "positive exact chunk boundary mapping")
	_check(world.terrain_value(Vector2i(31, -18)) == world.terrain_value(Vector2i(31, -18)), "terrain generation is deterministic")
	_check(world.terrain_value(Vector2i(-1000000, 999999)) == world.terrain_value(Vector2i(-1000000, 999999)), "large signed coordinates generate deterministically")

	var left_chunk := world.load_chunk(Vector2i(0, 0))
	var right_chunk := world.load_chunk(Vector2i(1, 0))
	_check(left_chunk.has(world.stable_cell_id(Vector2i(15, 0))) and right_chunk.has(world.stable_cell_id(Vector2i(16, 0))), "adjacent chunks include their shared world boundary cells")
	_check(left_chunk[world.stable_cell_id(Vector2i(15, 0))] == world.terrain_value(Vector2i(15, 0)), "left chunk border matches coordinate terrain")
	_check(right_chunk[world.stable_cell_id(Vector2i(16, 0))] == world.terrain_value(Vector2i(16, 0)), "right chunk border matches coordinate terrain")

	var edited_cell := Vector2i(-1, -1)
	world.load_chunk(world.world_to_chunk(edited_cell))
	world.set_cell_edit(edited_cell, 99)
	world.unload_chunk(world.world_to_chunk(edited_cell))
	world.load_chunk(world.world_to_chunk(edited_cell))
	_check(world.get_cell(edited_cell) == 99, "cell edit survives chunk unload and reload")
	world.set_cell_edit(Vector2i(16, 0), 88)
	world.unload_chunk(Vector2i(1, 0))
	_check(world.get_cell(Vector2i(16, 0)) == 88, "edit at a chunk boundary survives cache eviction")

	_check(world.add_parcel("parcel:alpha", [Vector2i(0, 0), Vector2i(1, 0)]), "stable parcel can be created")
	_check(not world.add_parcel("parcel:alpha", [Vector2i(2, 0)]), "duplicate parcel ID is rejected")
	_check(not world.add_parcel("", [Vector2i(2, 0)]), "empty parcel ID is rejected")
	_check(not world.add_parcel("parcel:invalid", []), "empty parcel geometry is rejected")
	_check(world.add_road_node("node:a", Vector2i(0, 0)), "road node can be created")
	_check(world.add_road_node("node:b", Vector2i(1, 0)), "second road node can be created")
	_check(world.add_road_edge("edge:a-b", "node:a", "node:b"), "road graph edge requires valid endpoint nodes")
	_check(not world.add_road_edge("edge:invalid", "node:a", "node:missing"), "invalid cross-reference is rejected")
	_check(not world.add_road_edge("edge:self", "node:a", "node:a"), "self-referencing road edge is rejected")
	_check(not world.add_road_node("node:a", Vector2i(2, 0)), "duplicate road node ID is rejected")

	var restored := WorldModelScript.new()
	_check(restored.load_data(world.to_dict()), "world schema round-trip loads")
	_check(restored.get_cell(edited_cell) == 99, "persistent edits survive world serialization")
	_check(restored.parcels.has("parcel:alpha") and restored.road_edges.has("edge:a-b"), "parcel and road references survive serialization")

	var invalid_roads: Dictionary = world.to_dict()
	invalid_roads["road_edges"]["edge:dangling"] = {"from": "node:a", "to": "node:missing"}
	var protected_world := WorldModelScript.new()
	protected_world.world_seed = 777
	_check(not protected_world.load_data(invalid_roads), "load rejects dangling road references")
	_check(protected_world.world_seed == 777 and protected_world.road_edges.is_empty(), "rejected road payload leaves existing world unchanged")

	var invalid_parcels: Dictionary = world.to_dict()
	invalid_parcels["parcels"]["parcel:broken"] = {"cells": [[1, "not-an-integer"]]}
	_check(not protected_world.load_data(invalid_parcels), "load rejects malformed parcel cell coordinates")
	_check(protected_world.world_seed == 777 and protected_world.parcels.is_empty(), "rejected parcel payload leaves existing world unchanged")
	var invalid_schema: Dictionary = world.to_dict()
	invalid_schema["schema_version"] = 999
	_check(not protected_world.load_data(invalid_schema), "load rejects unsupported schema version")
	var missing_section: Dictionary = world.to_dict()
	missing_section.erase("road_nodes")
	_check(not protected_world.load_data(missing_section), "load rejects missing required save sections")

	var sim := SimulationKernelScript.new()
	_check(not sim.apply_treasury_delta("", 25), "empty command ID is rejected")
	_check(sim.apply_treasury_delta("command:seed-grant", 25), "first command is applied")
	_check(sim.apply_treasury_delta("command:seed-grant", 25), "duplicate command is acknowledged")
	_check(sim.treasury == 25, "duplicate command cannot duplicate treasury")
	_check(not sim.apply_treasury_delta("command:seed-grant", 100), "reused command ID with a different payload is rejected")
	_check(sim.treasury == 25, "conflicting command replay cannot mutate treasury")
	sim.apply_treasury_delta("command:second-grant", 10)
	_check(sim.snapshot().applied_commands[0].id == "command:second-grant" and sim.snapshot().applied_commands[1].id == "command:seed-grant", "simulation snapshots sort command records deterministically")
	sim.advance_tick()
	_check(sim.snapshot().tick_index == 1, "logical tick advances independently of rendering")
	var encoded_sim_snapshot: Variant = JSON.parse_string(JSON.stringify(sim.snapshot()))
	var restored_sim := SimulationKernelScript.new()
	_check(restored_sim.load_snapshot(encoded_sim_snapshot), "simulation snapshot survives JSON encode/decode and restoration")
	_check(restored_sim.treasury == 35 and restored_sim.tick_index == 1, "restored simulation state preserves treasury and tick")
	_check(restored_sim.apply_treasury_delta("command:seed-grant", 25), "restored command ledger acknowledges an identical replay")
	_check(restored_sim.treasury == 35, "identical replay after restoration cannot duplicate treasury")
	_check(not restored_sim.apply_treasury_delta("command:seed-grant", 100), "restored command ledger rejects a conflicting replay")
	_check(restored_sim.treasury == 35, "conflicting replay after restoration leaves treasury unchanged")
	var invalid_sim_snapshot: Dictionary = sim.snapshot()
	invalid_sim_snapshot["applied_commands"].append({"id": "command:seed-grant", "amount": 25})
	_check(not restored_sim.load_snapshot(invalid_sim_snapshot), "simulation snapshot rejects duplicate command records")
	_check(restored_sim.treasury == 35 and restored_sim.tick_index == 1, "rejected simulation snapshot leaves live state unchanged")

	var save_path := "user://phase0_smoke_world.json"
	var first_data := world.to_dict()
	_check(SaveStoreScript.save_atomic(save_path, first_data) == OK, "first atomic save succeeds")
	var primary := SaveStoreScript.load_best(save_path)
	_check(primary.ok and primary.source == "primary", "valid primary save is preferred")
	var backup_collision_path := ProjectSettings.globalize_path(save_path + ".bak")
	_check(DirAccess.make_dir_absolute(backup_collision_path) == OK, "backup collision fixture can be created")
	var replacement_world := WorldModelScript.new()
	replacement_world.world_seed = 999
	_check(SaveStoreScript.save_atomic(save_path, {"schema_version": 1, "world_seed": 999}) == ERR_INVALID_DATA, "save rejects incomplete world payloads before touching disk")
	_check(SaveStoreScript.load_best(save_path).ok and int(SaveStoreScript.load_best(save_path).data.world_seed) == 123456, "rejected save payload leaves committed primary unchanged")
	_check(SaveStoreScript.save_atomic(save_path, replacement_world.to_dict()) != OK, "save reports backup rotation failure")
	var preserved_primary := SaveStoreScript.load_best(save_path)
	_check(preserved_primary.ok and preserved_primary.source == "primary" and int(preserved_primary.data.world_seed) == 123456, "backup rotation failure preserves the previous primary save")
	_check(DirAccess.remove_absolute(backup_collision_path) == OK, "backup collision fixture can be removed")
	_check(SaveStoreScript.save_atomic(save_path, replacement_world.to_dict()) == OK, "second valid world save rotates backup")
	var file := FileAccess.open(save_path, FileAccess.WRITE)
	if file != null:
		file.store_string(JSON.stringify({"schema_version": 1, "world_seed": 444}))
		file.flush()
		file.close()
	var structurally_invalid_recovery := SaveStoreScript.load_best(save_path)
	_check(structurally_invalid_recovery.ok and structurally_invalid_recovery.source == "backup", "valid JSON with incomplete world data falls back to known-good backup")
	_check(int(structurally_invalid_recovery.data.world_seed) == 123456, "structurally invalid primary cannot displace the last known-good backup")
	file = FileAccess.open(save_path, FileAccess.WRITE)
	if file != null:
		file.store_string("{broken json")
		file.flush()
		file.close()
	var recovered := SaveStoreScript.load_best(save_path)
	_check(recovered.ok and recovered.source == "backup", "corrupt primary recovers from last known-good backup")
	_check(int(recovered.data.world_seed) == 123456, "backup contains previous committed world")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(save_path))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(save_path + ".bak"))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(save_path + ".tmp"))

	var failed_save_path := "user://phase0_missing_directory/save.json"
	_check(SaveStoreScript.save_atomic(failed_save_path, first_data) != OK, "save reports failure when destination directory is unavailable")
	_check(not FileAccess.file_exists(failed_save_path), "failed save does not create a false committed save")

	_test_interrupted_save("after_temp_open", "primary", 100)
	_test_interrupted_save("after_temp_flush", "primary", 100)
	_test_interrupted_save("after_backup_rotation", "backup", 100)
	_test_interrupted_save("after_primary_commit", "primary", 200)

	print("Phase 0 smoke tests: %d checks, %d failures" % [checks, failures])

func _test_interrupted_save(stage: String, expected_source: String, expected_seed: int) -> void:
	var path := "user://phase0_fault_" + stage + ".json"
	for suffix in ["", ".bak", ".tmp"]:
		var absolute := ProjectSettings.globalize_path(path + suffix)
		if FileAccess.file_exists(path + suffix):
			DirAccess.remove_absolute(absolute)
	var original := WorldModelScript.new()
	original.world_seed = 100
	_check(SaveStoreScript.save_atomic(path, original.to_dict()) == OK, stage + ": baseline save commits")
	var replacement := WorldModelScript.new()
	replacement.world_seed = 200
	_check(SaveStoreScript._save_atomic(path, replacement.to_dict(), stage) != OK, stage + ": injected interruption is reported")
	var recovered := SaveStoreScript.load_best(path)
	_check(recovered.ok and recovered.source == expected_source, stage + ": recovery selects expected committed generation")
	_check(recovered.ok and int(recovered.data.get("world_seed", -1)) == expected_seed, stage + ": recovered world seed matches commit boundary")
	for suffix in ["", ".bak", ".tmp"]:
		var absolute := ProjectSettings.globalize_path(path + suffix)
		if FileAccess.file_exists(path + suffix):
			DirAccess.remove_absolute(absolute)
	quit(1 if failures > 0 else 0)
