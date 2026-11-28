extends SceneTree


func _initialize() -> void:
	call_deferred("_test_game")


func _test_game() -> void:
	TranslationServer.set_locale("nl")
	var game = load("res://main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	TranslationServer.set_locale("nl")
	game._load_level()
	assert("ALS MUUR_RECHTS DAN" in game.help_label.text)
	assert("ALS MUUR_RECHTS DAN" in game._example(4))
	var solutions := [
		"RECHTS 2\nOMLAAG 2\nRECHTS 3\nOMLAAG\nRECHTS 4\nOMHOOG 2",
		"OMLAAG 3\nRECHTS 4\nOMHOOG 4\nRECHTS 6\nOMLAAG",
		"HERHAAL 5\nRECHTS\nOMLAAG\nEINDE",
		"HERHAAL 4\nRECHTS\nALS MUUR_RECHTS DAN\nOMLAAG\nRECHTS 2\nOMHOOG\nANDERS\nRECHTS 2\nEINDE\nEINDE",
	]
	for index in range(game.LEVELS.size()):
		var level: Dictionary = game.LEVELS[index]
		game.engine.load_level(level)
		var seen := {}
		for kind in ["obstacles", "rocks", "animals"]:
			for cell in level[kind]:
				assert(cell.x >= 0 and cell.x < 16 and cell.y >= 0 and cell.y < 16)
				assert(cell != level.start and cell != level.goal and not seen.has(cell))
				seen[cell] = true
		assert(game.engine.start(solutions[index]))
		for i in range(100):
			var result: String = game.engine.step()
			assert(result != "error" and result != "done")
			if result == "won":
				break
		assert(game.engine.finished)
	game._load_level()
	game.editor.text = solutions[0]
	for i in range(14):
		game._step()
	assert(game.engine.finished)
	assert(not game.next_button.disabled)
	assert("geslaagd" in game.status_label.text)
	game._next_level()
	assert(game.level_index == 1)
	game.editor.text = "ONBEKEND"
	game._step()
	assert("onbekend commando" in game.status_label.text)
	game.editor.text = "RECHTS 3"
	for i in range(3):
		game._step()
	assert("Botsing" in game.status_label.text)
	game._reset()
	assert(game.engine.position == game.LEVELS[1].start)
	assert(game.editor.text == "RECHTS 3")
	assert(not game.step_button.disabled)
	print("Cruiser game tests passed.")
	quit()
