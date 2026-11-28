extends SceneTree

const CruiserEngine = preload("res://scripts/engine.gd")


func _initialize() -> void:
	TranslationServer.set_locale("nl")
	var engine = CruiserEngine.new()
	var level := {"start": Vector2i(0, 0), "goal": Vector2i(3, 0), "obstacles": [Vector2i(1, 0)]}
	engine.load_level(level)
	assert(engine.start("ALS MUUR_RECHTS DAN\nOMLAAG\nHERHAAL 3\nRECHTS\nEINDE\nOMHOOG\nANDERS\nRECHTS 3\nEINDE"))
	for i in range(4):
		assert(engine.step() == "moved")
	assert(engine.step() == "won")
	assert(engine.position == level.goal)
	engine.load_level({"start": Vector2i(0, 0), "goal": Vector2i(3, 0), "obstacles": []})
	assert(engine.start("ALS MUUR_RECHTS DAN\nOMLAAG\nANDERS\nRECHTS 3\nEINDE"))
	assert(engine.step() == "moved")
	assert(engine.step() == "moved")
	assert(engine.step() == "won")
	engine.load_level(level)
	assert(engine.start("RECHTS"))
	assert(engine.step() == "error")
	assert(not engine.error.is_empty())
	assert(not engine.start("HERHAAL 2\nRECHTS"))
	assert("EINDE" in engine.error)
	assert(not engine.start("ANDERS"))
	assert(not engine.start("RECHTS 0"))
	for kind in ["obstacles", "rocks", "animals"]:
		var obstacle_level := {"start": Vector2i(0, 0), "goal": Vector2i(0, 1), kind: [Vector2i(1, 0)]}
		engine.load_level(obstacle_level)
		assert(engine.blocked("RECHTS"))
		assert(engine.start("ALS MUUR_RECHTS DAN\nOMLAAG\nANDERS\nRECHTS\nEINDE"))
		assert(engine.step() == "won")
		engine.load_level(obstacle_level)
		assert(engine.start("RECHTS"))
		assert(engine.step() == "error")
	engine.load_level({"start": Vector2i(0, 0), "goal": Vector2i(15, 15), "obstacles": []})
	assert(engine.start("HERHAAL 1000\nHERHAAL 1000\nEINDE\nEINDE"))
	assert(engine.step() == "error")
	for locale in ["en", "nl", "fr", "de"]:
		TranslationServer.set_locale(locale)
		var words: Dictionary = engine.command_words()
		engine.load_level({"start": Vector2i(0, 0), "goal": Vector2i(0, 1), "obstacles": [Vector2i(1, 0)]})
		var conditional := "%s %s_%s %s\n%s\n%s\n%s\n%s" % [
			words.IF, words.WALL, words.RIGHT, words.THEN,
			words.DOWN, words.ELSE, words.RIGHT, words.END,
		]
		assert(engine.start(conditional))
		assert(engine.step() == "won")
		assert(engine.position == Vector2i(0, 1))
	TranslationServer.set_locale("nl")
	print("Cruiser engine tests passed.")
	quit()
