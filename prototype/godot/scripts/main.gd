extends Node2D

const WorldModelScript = preload("res://scripts/world_model.gd")

var world: WorldModel

func _ready() -> void:
	world = WorldModelScript.new()
	world.world_seed = 240701
	for chunk_y in range(-1, 1):
		for chunk_x in range(-1, 1):
			world.load_chunk(Vector2i(chunk_x, chunk_y))
	queue_redraw()

func _draw() -> void:
	# Small isometric proof scene; the simulation model is independent of this view.
	for y in range(-8, 8):
		for x in range(-8, 8):
			var cell := Vector2i(x, y)
			var height := world.terrain_value(cell)
			var center := Vector2(360.0 + float(x - y) * 18.0, 520.0 + float(x + y) * 9.0)
			var diamond := PackedVector2Array([
				center + Vector2(0, -9),
				center + Vector2(18, 0),
				center + Vector2(0, 9),
				center + Vector2(-18, 0)
			])
			var shade := 0.18 + float(height) * 0.035
			draw_colored_polygon(diamond, Color(shade * 0.72, shade, shade * 0.78))
			draw_polyline(PackedVector2Array([
				diamond[0], diamond[1], diamond[2], diamond[3], diamond[0]
			]), Color(0.10, 0.16, 0.13, 0.8), 1.0, true)

	draw_string(ThemeDB.fallback_font, Vector2(24, 52), "TOWN BUILDER  /  PHASE 0", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color(0.92, 0.96, 0.92))
	draw_string(ThemeDB.fallback_font, Vector2(24, 82), "Godot candidate • deterministic terrain • isometric view", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.72, 0.82, 0.75))
	draw_string(ThemeDB.fallback_font, Vector2(24, 1220), "PROTOTYPE ONLY  •  NOT A PLAYABLE BUILD", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.85, 0.76, 0.48))
