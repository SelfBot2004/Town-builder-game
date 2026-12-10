extends SceneTree

const WorldModelScript = preload("res://scripts/world_model.gd")
const SimulationKernelScript = preload("res://scripts/simulation_kernel.gd")
const SaveStoreScript = preload("res://scripts/save_store.gd")
const OfflineCatchUpScript = preload("res://scripts/offline_catch_up.gd")
const TrustedClockScript = preload("res://scripts/trusted_clock.gd")
const TrustedClockScript = preload("res://scripts/trusted_clock.gd")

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

	var offline_kernel := SimulationKernelScript.new()
	offline_kernel.tick_index = 7
	var offline := OfflineCatchUpScript.new()
	_check(offline.begin(offline_kernel, 1000, 1125, 10, 3600, 5), "offline catch-up accepts a valid elapsed-time window")
	_check(offline.target_ticks == 13 and offline.carry_out_seconds == 0, "offline catch-up converts elapsed time plus carry into exact ticks")
	_check(offline.process_batch(offline_kernel, 4) == 4, "offline catch-up processes only the configured batch budget")
	_check(not offline.complete and offline.processed_ticks == 4, "partial catch-up retains a resumable cursor")
	var offline_cursor_json: Variant = JSON.parse_string(JSON.stringify(offline.snapshot()))
	var resumed_offline := OfflineCatchUpScript.new()
	_check(resumed_offline.load_snapshot(offline_cursor_json), "offline cursor survives JSON encode/decode")
	_check(resumed_offline.process_batch(offline_kernel, 3) == 3, "restored cursor resumes at the next deterministic tick")
	_check(resumed_offline.process_batch(offline_kernel, 20) == 6, "final catch-up batch is bounded by remaining ticks")
	_check(resumed_offline.complete and offline_kernel.tick_index == 20, "catch-up reaches exact target tick without duplication")
	_check(resumed_offline.trusted_timestamp == 1125, "trusted timestamp advances only after catch-up completes")
	_check(resumed_offline.process_batch(offline_kernel, 1) == 0, "completed catch-up cannot be applied twice")
	var wrong_kernel := SimulationKernelScript.new()
	var mismatched_offline := OfflineCatchUpScript.new()
	_check(mismatched_offline.load_snapshot(offline_cursor_json), "partial offline cursor is independently restorable")
	_check(mismatched_offline.process_batch(wrong_kernel, 1) == -1, "cursor rejects resume against mismatched kernel tick")
	var capped_kernel := SimulationKernelScript.new()
	var capped_offline := OfflineCatchUpScript.new()
	_check(capped_offline.begin(capped_kernel, 1000, 100000, 10, 100), "catch-up accepts a large clock interval for bounded handling")
	_check(capped_offline.capped and capped_offline.target_ticks == 10, "implausibly long absence is capped to configured elapsed seconds")
	_check(capped_offline.process_batch(capped_kernel, 10) == 10 and capped_offline.trusted_timestamp == 100000, "capped catch-up completes and consumes the observed timestamp")
	var rollback_kernel := SimulationKernelScript.new()
	var rollback_offline := OfflineCatchUpScript.new()
	_check(rollback_offline.begin(rollback_kernel, 1000, 900, 10, 100), "clock rollback is handled as a valid defensive state")
	_check(rollback_offline.clock_rollback and rollback_offline.complete and rollback_offline.target_ticks == 0, "clock rollback grants no offline ticks")
	_check(rollback_offline.trusted_timestamp == 1000 and rollback_kernel.tick_index == 0, "clock rollback preserves last trusted timestamp and simulation")
	var invalid_offline_snapshot: Dictionary = resumed_offline.snapshot()
	invalid_offline_snapshot["processed_ticks"] = 999
	_check(not resumed_offline.load_snapshot(invalid_offline_snapshot), "offline cursor rejects processed count beyond target")
	_check(resumed_offline.processed_ticks == 13 and resumed_offline.trusted_timestamp == 1125, "invalid offline cursor leaves active cursor unchanged")

	var trusted_clock := TrustedClockScript.new()
	_check(trusted_clock.load_snapshot({"schema_version": 1, "trusted_unix_seconds": 1000, "carry_milliseconds": 500}), "trusted clock restores persisted trusted time and sub-second carry")
	var offline_plan := trusted_clock.plan_offline_window(1125, 60)
	_check(offline_plan.ok and offline_plan.elapsed_seconds == 60 and offline_plan.capped, "trusted clock caps offline wall-clock interval without mutating trusted time")
	_check(trusted_clock.trusted_unix_seconds == 1000, "trusted time does not advance before catch-up completes")
	var clock_kernel := SimulationKernelScript.new()
	var clock_catchup := OfflineCatchUpScript.new()
	_check(clock_catchup.begin(clock_kernel, 1000, 1125, 10, 60, 0), "trusted-clock offline plan can be executed by catch-up scheduler")
	_check(clock_catchup.process_batch(clock_kernel, 20) == 6 and clock_catchup.complete, "trusted-clock catch-up completes before active session")
	_check(trusted_clock.activate_session(offline_plan, 5000, clock_catchup.complete), "trusted clock activates monotonic session after catch-up")
	_check(trusted_clock.trusted_unix_seconds == 1125, "trusted clock commits observed wall time after completed catch-up")
	_check(trusted_clock.sample_active_elapsed(6750) == 2, "monotonic sampling returns whole active seconds")
	_check(trusted_clock.trusted_unix_seconds == 1127 and trusted_clock.carry_milliseconds == 250, "monotonic sample updates trusted time and retains sub-second remainder")
	_check(trusted_clock.sample_active_elapsed(6500) == -1, "monotonic rollback within a session is rejected")
	_check(trusted_clock.sample_active_elapsed(8000) == 1, "later monotonic sample includes carried milliseconds exactly once")
	var saved_clock: Variant = JSON.parse_string(JSON.stringify(trusted_clock.snapshot()))
	var restored_clock := TrustedClockScript.new()
	_check(restored_clock.load_snapshot(saved_clock), "trusted clock snapshot survives JSON round-trip")
	_check(not restored_clock.active and restored_clock.trusted_unix_seconds == 1128 and restored_clock.carry_milliseconds == 500, "restored clock resets monotonic anchor but preserves trusted time")
	var rollback_plan := restored_clock.plan_offline_window(900, 3600)
	_check(rollback_plan.ok and rollback_plan.clock_rollback and rollback_plan.elapsed_seconds == 0, "wall-clock rollback yields no offline elapsed time")
	_check(restored_clock.activate_session(rollback_plan, 100, true), "trusted clock can resume after defensive wall-clock rollback")
	_check(restored_clock.trusted_unix_seconds == 1128, "wall-clock rollback cannot reduce trusted time")
	_check(restored_clock.sample_active_elapsed(600) == 1, "active time after rollback uses monotonic source only")
	var invalid_clock: Dictionary = restored_clock.snapshot()
	invalid_clock["carry_milliseconds"] = 1000
	_check(not restored_clock.load_snapshot(invalid_clock), "trusted clock rejects invalid sub-second carry")
	_check(restored_clock.trusted_unix_seconds == 1129, "invalid clock snapshot leaves trusted time unchanged")
	var system_clock := TrustedClockScript.new()
	var system_plan := system_clock.plan_system_offline_window(60)
	_check(system_plan.ok, "Godot system wall clock adapter returns a valid offline plan")
	_check(system_clock.activate_system_session(system_plan, true), "Godot monotonic clock adapter activates a session")
	_check(system_clock.sample_system_active_elapsed() >= 0, "Godot monotonic clock adapter samples active elapsed time")

	var game_save_path := "user://phase0_game_state.json"
	for suffix in ["", ".bak", ".tmp"]:
		var absolute := ProjectSettings.globalize_path(game_save_path + suffix)
		if FileAccess.file_exists(game_save_path + suffix):
			DirAccess.remove_absolute(absolute)
	var save_cursor := OfflineCatchUpScript.new()
	_check(save_cursor.begin(sim, 1000, 1060, 10, 3600), "save cursor starts from current simulation tick")
	_check(save_cursor.process_batch(sim, 2) == 2, "save cursor advances a partial batch before persistence")
	_check(SaveStoreScript.save_game_state(game_save_path, world.to_dict(), sim.snapshot(), save_cursor.snapshot(), trusted_clock.snapshot()) == OK, "combined world, simulation, cursor and trusted clock envelope saves atomically")
	var loaded_game := SaveStoreScript.load_game_state(game_save_path)
	_check(loaded_game.ok and not loaded_game.legacy_world_only, "combined game save loads as current envelope")
	_check(int(loaded_game.world.world_seed) == 123456, "combined game save restores world data")
	var loaded_game_sim := SimulationKernelScript.new()
	_check(loaded_game_sim.load_snapshot(loaded_game.simulation), "combined game save restores simulation snapshot")
	_check(loaded_game_sim.treasury == 35 and loaded_game_sim.tick_index == 3, "combined game save preserves simulation counters and processed offline ticks")
	var loaded_offline_cursor := OfflineCatchUpScript.new()
	_check(loaded_offline_cursor.load_snapshot(loaded_game.offline_catchup), "combined game save restores offline catch-up cursor")
	_check(loaded_offline_cursor.processed_ticks == 2 and not loaded_offline_cursor.complete, "combined game save preserves partial catch-up progress")
	_check(loaded_offline_cursor.process_batch(loaded_game_sim, 10) == 4 and loaded_offline_cursor.complete, "restored on-disk cursor resumes remaining catch-up ticks")
	var loaded_trusted_clock := TrustedClockScript.new()
	_check(loaded_trusted_clock.load_snapshot(loaded_game.trusted_clock), "combined game save restores trusted clock snapshot")
	_check(loaded_trusted_clock.trusted_unix_seconds == 1128 and loaded_trusted_clock.carry_milliseconds == 500, "combined game save preserves trusted time and sub-second carry")
	_check(loaded_game_sim.tick_index == 7 and loaded_offline_cursor.trusted_timestamp == 1060, "resumed disk cursor completes exact target and commits timestamp")
	_check(loaded_game_sim.apply_treasury_delta("command:seed-grant", 25), "combined game save preserves command replay identity")
	_check(loaded_game_sim.treasury == 35, "combined save reload cannot reapply an existing command")
	var second_game_world := WorldModelScript.new()
	second_game_world.world_seed = 999
	var second_game_sim := SimulationKernelScript.new()
	second_game_sim.apply_treasury_delta("command:later-grant", 90)
	var second_offline_cursor := OfflineCatchUpScript.new()
	_check(second_offline_cursor.begin(second_game_sim, 2000, 2040, 10, 3600), "second generation offline cursor begins")
	_check(second_offline_cursor.process_batch(second_game_sim, 1) == 1, "second generation offline cursor has partial progress")
	var second_trusted_clock := TrustedClockScript.new()
	_check(second_trusted_clock.load_snapshot({"schema_version": 1, "trusted_unix_seconds": 2000, "carry_milliseconds": 250}), "second trusted clock generation loads")
	_check(SaveStoreScript.save_game_state(game_save_path, second_game_world.to_dict(), second_game_sim.snapshot(), second_offline_cursor.snapshot(), second_trusted_clock.snapshot()) == OK, "second combined save rotates a complete world/simulation/cursor/clock envelope")
	var game_file := FileAccess.open(game_save_path, FileAccess.READ)
	var broken_game_primary: Variant = {}
	if game_file != null:
		broken_game_primary = JSON.parse_string(game_file.get_as_text())
		game_file.close()
	if broken_game_primary is Dictionary:
		var invalid_cursor_envelope: Dictionary = broken_game_primary.duplicate(true)
	invalid_cursor_envelope["offline_catchup"]["processed_ticks"] = 999
	_check(not SaveStoreScript._is_valid_payload(invalid_cursor_envelope), "combined save rejects an invalid offline cursor")
	broken_game_primary["trusted_clock"]["carry_milliseconds"] = 1000
	_check(not SaveStoreScript._is_valid_payload(broken_game_primary), "combined save rejects an invalid trusted clock")
	game_file = FileAccess.open(game_save_path, FileAccess.WRITE)
	if game_file != null:
		game_file.store_string(JSON.stringify(broken_game_primary))
		game_file.flush()
		game_file.close()
	var game_backup_recovery := SaveStoreScript.load_game_state(game_save_path)
	_check(game_backup_recovery.ok and game_backup_recovery.source == "backup", "invalid simulation section rejects whole primary envelope")
	_check(int(game_backup_recovery.world.world_seed) == 123456, "combined backup restores matching world generation")
	var backup_sim := SimulationKernelScript.new()
	_check(backup_sim.load_snapshot(game_backup_recovery.simulation) and backup_sim.treasury == 35 and backup_sim.tick_index == 3, "combined backup restores matching simulation generation")
	var backup_cursor := OfflineCatchUpScript.new()
	_check(backup_cursor.load_snapshot(game_backup_recovery.offline_catchup), "combined backup restores matching offline cursor")
	var backup_clock := TrustedClockScript.new()
	_check(backup_clock.load_snapshot(game_backup_recovery.trusted_clock) and backup_clock.trusted_unix_seconds == 1128, "combined backup restores matching trusted clock")
	_check(backup_cursor.process_batch(backup_sim, 10) == 4 and backup_cursor.complete, "backup cursor resumes from the same simulation generation")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(game_save_path))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(game_save_path + ".bak"))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(game_save_path + ".tmp"))

	var legacy_game_path := "user://phase0_legacy_world.json"
	_check(SaveStoreScript.save_atomic(legacy_game_path, world.to_dict()) == OK, "legacy world-only save fixture is created")
	var legacy_game := SaveStoreScript.load_game_state(legacy_game_path)
	_check(legacy_game.ok and legacy_game.legacy_world_only, "legacy world-only save remains readable through game-state loader")
	_check(legacy_game.world.has("world_seed") and legacy_game.simulation.has("applied_commands"), "legacy load initializes an empty simulation snapshot")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(legacy_game_path))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(legacy_game_path + ".bak"))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(legacy_game_path + ".tmp"))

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
