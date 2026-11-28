extends Control

var engine
var animation_time := 0.0
var redraw_timer := 0.0


func _process(delta: float) -> void:
	animation_time += delta
	redraw_timer += delta
	if redraw_timer >= 0.1 and is_visible_in_tree() and engine != null:
		redraw_timer = 0.0
		queue_redraw()


func _draw() -> void:
	if engine == null:
		return
	var side := minf(size.x, size.y)
	var tile: float = side / engine.SIZE
	var origin := (size - Vector2(side, side)) / 2.0
	for y in range(engine.SIZE):
		for x in range(engine.SIZE):
			var cell := Vector2i(x, y)
			var rect := Rect2(origin + Vector2(x, y) * tile, Vector2(tile - 1, tile - 1))
			var color := Color("#233449") if (x + y) % 2 == 0 else Color("#293c50")
			if cell == engine.goal:
				color = Color("#63d6a5")
			draw_rect(rect, color)
			if engine.obstacle_types.has(cell):
				_draw_obstacle(rect, engine.obstacle_types[cell], cell)
			if cell == engine.goal:
				var star := PackedVector2Array()
				for point in range(10):
					var radius := tile * (0.32 if point % 2 == 0 else 0.14)
					var angle := -PI / 2.0 + point * PI / 5.0
					star.append(rect.get_center() + Vector2(cos(angle), sin(angle)) * radius)
				draw_colored_polygon(star, Color("#153a31"))
	var center: Vector2 = origin + (Vector2(engine.position) + Vector2(0.5, 0.5)) * tile
	draw_circle(center, tile * 0.37, Color("#ffd168"))
	draw_circle(center, tile * 0.23, Color("#fcf6db"))
	draw_circle(center, tile * 0.08, Color("#40536a"))


func _draw_obstacle(rect: Rect2, kind: String, cell: Vector2i) -> void:
	var center := rect.get_center()
	var unit := rect.size.x
	match kind:
		"obstacles":
			var wall := rect.grow(-unit * 0.06)
			draw_rect(wall, Color("#d57b59"))
			draw_line(Vector2(wall.position.x, center.y), Vector2(wall.end.x, center.y), Color("#8f4e3e"), unit * 0.05)
			draw_line(Vector2(center.x - unit * 0.15, wall.position.y), Vector2(center.x - unit * 0.15, center.y), Color("#8f4e3e"), unit * 0.05)
			draw_line(Vector2(center.x + unit * 0.15, center.y), Vector2(center.x + unit * 0.15, wall.end.y), Color("#8f4e3e"), unit * 0.05)
		"rocks":
			var rock := PackedVector2Array([
				center + Vector2(-0.41, 0.25) * unit, center + Vector2(-0.32, -0.22) * unit,
				center + Vector2(-0.08, -0.40) * unit, center + Vector2(0.30, -0.28) * unit,
				center + Vector2(0.42, 0.18) * unit, center + Vector2(0.20, 0.35) * unit,
				center + Vector2(-0.22, 0.37) * unit,
			])
			draw_colored_polygon(rock, Color("#aeb9c4"))
			draw_line(center + Vector2(-0.20, -0.10) * unit, center + Vector2(0.02, -0.25) * unit, Color("#e5edf1"), unit * 0.06)
		"animals":
			var bob := sin(animation_time * 3.0 + cell.x + cell.y) * unit * 0.04
			center.y += bob
			var ear_color := Color("#a47dd5")
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(-0.30, -0.02) * unit, center + Vector2(-0.31, -0.45) * unit,
				center + Vector2(-0.04, -0.18) * unit,
			]), ear_color)
			draw_colored_polygon(PackedVector2Array([
				center + Vector2(0.30, -0.02) * unit, center + Vector2(0.31, -0.45) * unit,
				center + Vector2(0.04, -0.18) * unit,
			]), ear_color)
			draw_circle(center + Vector2(0, 0.08) * unit, unit * 0.31, ear_color)
			var eye_color := Color("#34294c")
			draw_circle(center + Vector2(-0.11, 0.04) * unit, unit * 0.045, eye_color)
			draw_circle(center + Vector2(0.11, 0.04) * unit, unit * 0.045, eye_color)
			draw_circle(center + Vector2(0, 0.17) * unit, unit * 0.045, Color("#f6d5e5"))
