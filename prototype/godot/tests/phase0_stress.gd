extends SceneTree

const WorldModelScript = preload("res://scripts/world_model.gd")
const SimulationKernelScript = preload("res://scripts/simulation_kernel.gd")

var checks: int = 0
var failures: int = 0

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
	world.world_seed = 908172635
	var expected_edits: Array = []
	var visited_cells: int = 0
	var chunk_sizes_valid: bool = true

	# Exercise a signed 8x8 chunk region (16,384 cells), evicting chunks
	# while keeping authoritative edits outside the disposable render cache.
	for chunk_y in range(-4, 4):
		for chunk_x in range(-4, 4):
			var chunk := Vector2i(chunk_x, chunk_y)
			var cells: Dictionary = world.load_chunk(chunk)
			if cells.size() != WorldModelScript.CHUNK_SIZE * WorldModelScript.CHUNK_SIZE:
				chunk_sizes_valid = false
			for local_y in range(WorldModelScript.CHUNK_SIZE):
				for local_x in range(WorldModelScript.CHUNK_SIZE):
					visited_cells += 1
					var cell := Vector2i(
						chunk_x * WorldModelScript.CHUNK_SIZE + local_x,
						chunk_y * WorldModelScript.CHUNK_SIZE + local_y
					)
					if visited_cells % 251 == 0:
						var value: int = 100 + (visited_cells % 1000)
						world.set_cell_edit(cell, value)
						expected_edits.append([cell.x, cell.y, value])
			world.unload_chunk(chunk)

	_check(chunk_sizes_valid, "every streamed chunk contains exactly 256 cells")
	_check(visited_cells == 16384, "signed chunk-region workload visits all 16,384 cells")
	_check(world.loaded_chunks.is_empty(), "all streamed chunks can be evicted without retaining cache entries")
	_check(expected_edits.size() > 50, "stress workload creates a meaningful persistent edit set")

	var reload_matches: bool = true
	for chunk_y in range(-4, 4):
		for chunk_x in range(-4, 4):
			world.load_chunk(Vector2i(chunk_x, chunk_y))
	for edit in expected_edits:
		var cell := Vector2i(int(edit[0]), int(edit[1]))
		var key := world.stable_cell_id(cell)
		var chunk_cells: Dictionary = world.loaded_chunks[world.chunk_key(world.world_to_chunk(cell))]
		if chunk_cells.get(key, null) != int(edit[2]):
			reload_matches = false
			break
	_check(reload_matches, "all persistent edits restore into their reloaded chunks")

	var restored := WorldModelScript.new()
	_check(restored.load_data(world.to_dict()), "stress world survives full schema serialization")
	_check(restored.to_dict() == world.to_dict(), "stress world round-trip preserves canonical authoritative data")

	var sim := SimulationKernelScript.new()
	sim.apply_treasury_delta("stress:once", 1234)
	for replay_index in range(10000):
		sim.apply_treasury_delta("stress:once", 1234)
	for tick_index in range(100000):
		sim.advance_tick()
	_check(sim.treasury == 1234, "10,000 duplicate command replays cannot duplicate treasury")
	_check(sim.tick_index == 100000, "100,000 logical ticks complete without skipped or duplicated indices")
	_check(sim.snapshot().applied_commands.size() == 1 and sim.snapshot().applied_commands[0].id == "stress:once" and int(sim.snapshot().applied_commands[0].amount) == 1234, "long-run command identity and immutable payload remain stable")

	print("Phase 0 stress tests: %d checks, %d failures" % [checks, failures])
	quit(1 if failures > 0 else 0)
