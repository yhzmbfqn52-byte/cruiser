extends Control

const CruiserEngine = preload("res://scripts/engine.gd")
const Board = preload("res://scripts/board.gd")

const LEVELS := [
	{
		"title": "level_1_title",
		"hint": "level_1_hint",
		"start": Vector2i(1, 2), "goal": Vector2i(10, 3),
		"obstacles": [Vector2i(4, 1), Vector2i(4, 2), Vector2i(4, 3), Vector2i(4, 5), Vector2i(4, 6), Vector2i(4, 7), Vector2i(7, 3), Vector2i(7, 4), Vector2i(7, 6), Vector2i(7, 7), Vector2i(11, 8), Vector2i(12, 8), Vector2i(13, 8)],
		"rocks": [Vector2i(0, 0), Vector2i(2, 1), Vector2i(5, 1), Vector2i(8, 2), Vector2i(11, 4), Vector2i(2, 7), Vector2i(9, 9)],
		"animals": [Vector2i(6, 1), Vector2i(9, 6), Vector2i(12, 2), Vector2i(1, 10)],
		"example": 1
	},
	{
		"title": "level_2_title",
		"hint": "level_2_hint",
		"start": Vector2i(2, 5), "goal": Vector2i(12, 5),
		"obstacles": [Vector2i(5, 1), Vector2i(5, 2), Vector2i(5, 3), Vector2i(5, 4), Vector2i(5, 5), Vector2i(5, 6), Vector2i(5, 7), Vector2i(5, 9), Vector2i(5, 10), Vector2i(5, 11), Vector2i(5, 12), Vector2i(9, 3), Vector2i(9, 5), Vector2i(9, 6), Vector2i(9, 7), Vector2i(9, 8), Vector2i(9, 9), Vector2i(9, 10), Vector2i(9, 11), Vector2i(9, 12), Vector2i(9, 13), Vector2i(9, 14)],
		"rocks": [Vector2i(3, 3), Vector2i(6, 3), Vector2i(7, 6), Vector2i(11, 7), Vector2i(12, 9), Vector2i(2, 11), Vector2i(13, 3)],
		"animals": [Vector2i(3, 10), Vector2i(7, 10), Vector2i(11, 2), Vector2i(13, 8), Vector2i(1, 2)],
		"example": 2
	},
	{
		"title": "level_3_title",
		"hint": "level_3_hint",
		"start": Vector2i(2, 2), "goal": Vector2i(7, 7),
		"obstacles": [Vector2i(4, 2), Vector2i(5, 3), Vector2i(6, 4), Vector2i(7, 5), Vector2i(8, 6), Vector2i(2, 3), Vector2i(3, 4), Vector2i(4, 5), Vector2i(5, 6), Vector2i(6, 7), Vector2i(10, 2), Vector2i(10, 3), Vector2i(10, 4), Vector2i(10, 5), Vector2i(3, 10), Vector2i(4, 10), Vector2i(5, 10)],
		"rocks": [Vector2i(1, 1), Vector2i(6, 1), Vector2i(8, 3), Vector2i(2, 6), Vector2i(8, 9), Vector2i(12, 7), Vector2i(6, 12)],
		"animals": [Vector2i(1, 5), Vector2i(9, 1), Vector2i(11, 6), Vector2i(3, 8), Vector2i(9, 11)],
		"example": 3
	},
	{
		"title": "level_4_title",
		"hint": "level_4_hint",
		"start": Vector2i(1, 7), "goal": Vector2i(13, 7),
		"obstacles": [Vector2i(3, 7), Vector2i(12, 7), Vector2i(3, 4), Vector2i(4, 4), Vector2i(5, 4), Vector2i(7, 3), Vector2i(7, 4), Vector2i(7, 5), Vector2i(10, 3), Vector2i(11, 3), Vector2i(12, 3), Vector2i(3, 10), Vector2i(4, 10), Vector2i(5, 10), Vector2i(8, 11), Vector2i(9, 11), Vector2i(10, 11)],
		"rocks": [Vector2i(6, 7), Vector2i(2, 2), Vector2i(6, 2), Vector2i(10, 5), Vector2i(12, 10), Vector2i(1, 12)],
		"animals": [Vector2i(9, 7), Vector2i(1, 4), Vector2i(5, 12), Vector2i(11, 13), Vector2i(14, 4)],
		"example": 4
	},
]

var engine = CruiserEngine.new()
var level_index := 0
var board: Control
var editor: TextEdit
var level_label: Label
var hint_label: Label
var help_label: Label
var status_label: Label
var run_button: Button
var step_button: Button
var next_button: Button
var running := false
var program_started := false
var generation := 0
var layout: BoxContainer


func _ready() -> void:
	var override_locale := _get_language_override()
	var system_locale := override_locale
	if system_locale.is_empty():
		system_locale = TranslationServer.get_locale().substr(0, 2).to_lower()
	TranslationServer.set_locale(system_locale if system_locale in ["en", "nl", "fr", "de"] else "en")
	_build_ui()
	_load_level()
	get_viewport().size_changed.connect(_resize_layout)
	_resize_layout()


func _get_language_override() -> String:
	var args := OS.get_cmdline_args()
	for i in args.size():
		if args[i] == "--language" and i + 1 < args.size():
			return args[i + 1].substr(0, 2).to_lower()
		if args[i].begins_with("--language="):
			return args[i].split("=", true, 1)[1].substr(0, 2).to_lower()
	if OS.has_feature("web"):
		var browser_locale = JavaScriptBridge.eval("new URLSearchParams(window.location.search).get('lang') || ''")
		if browser_locale != null:
			return str(browser_locale).substr(0, 2).to_lower()
	return ""


func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#142131")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 20)
	add_child(margin)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	margin.add_child(scroll)
	layout = BoxContainer.new()
	layout.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	layout.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_theme_constant_override("separation", 20)
	scroll.add_child(layout)
	var left := VBoxContainer.new()
	left.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(left)
	var title := Label.new()
	title.text = tr("app_title")
	title.add_theme_font_size_override("font_size", 25)
	left.add_child(title)
	level_label = Label.new()
	level_label.add_theme_font_size_override("font_size", 19)
	left.add_child(level_label)
	hint_label = Label.new()
	hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	left.add_child(hint_label)
	board = Board.new()
	board.custom_minimum_size = Vector2(320, 320)
	board.size_flags_vertical = Control.SIZE_EXPAND_FILL
	board.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	board.engine = engine
	left.add_child(board)
	var legend := Label.new()
	legend.text = tr("legend")
	legend.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	left.add_child(legend)
	var right := VBoxContainer.new()
	right.custom_minimum_size = Vector2(340, 0)
	right.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(right)
	var editor_title := Label.new()
	editor_title.text = tr("your_program")
	editor_title.add_theme_font_size_override("font_size", 18)
	right.add_child(editor_title)
	editor = TextEdit.new()
	editor.custom_minimum_size.y = 220
	editor.size_flags_vertical = Control.SIZE_EXPAND_FILL
	editor.placeholder_text = tr("editor_placeholder")
	editor.add_theme_font_size_override("font_size", 18)
	editor.text_changed.connect(_on_text_changed)
	right.add_child(editor)
	var buttons := HBoxContainer.new()
	right.add_child(buttons)
	run_button = _button(tr("button_start"), _run, buttons)
	step_button = _button(tr("button_step"), _step, buttons)
	_button(tr("button_reset"), _reset, buttons)
	next_button = _button(tr("button_next"), _next_level, buttons)
	status_label = Label.new()
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_label.custom_minimum_size.y = 54
	right.add_child(status_label)
	help_label = Label.new()
	var words: Dictionary = engine.command_words()
	help_label.text = "\n".join([
		tr("help_heading"),
		tr("help_moves") % [words.RIGHT, words.LEFT, words.UP, words.DOWN, tr("help_optional_count")],
		tr("help_repeat") % [words.REPEAT, tr("help_count"), words.END],
		tr("help_if") % [words.IF, words.WALL, words.RIGHT, words.THEN, words.ELSE, words.END],
		tr("help_wall"),
		tr("help_other_walls") % [words.WALL, words.LEFT, words.WALL, words.UP, words.WALL, words.DOWN],
		tr("help_comment"),
	])
	help_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	help_label.add_theme_font_size_override("font_size", 14)
	right.add_child(help_label)


func _resize_layout() -> void:
	layout.vertical = get_viewport_rect().size.x < get_viewport_rect().size.y


func _button(text: String, action: Callable, parent: Control) -> Button:
	var button := Button.new()
	button.text = text
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(action)
	parent.add_child(button)
	return button


func _load_level() -> void:
	generation += 1
	running = false
	program_started = false
	var level: Dictionary = LEVELS[level_index]
	engine.load_level(level)
	level_label.text = tr("level_number") % [level_index + 1, LEVELS.size(), tr(level.title)]
	hint_label.text = tr(level.hint)
	editor.editable = true
	editor.text = _example(level.example)
	status_label.text = tr("status_ready")
	next_button.disabled = true
	_update_controls()
	board.queue_redraw()


func _reset() -> void:
	generation += 1
	running = false
	program_started = false
	engine.load_level(LEVELS[level_index])
	editor.editable = true
	next_button.disabled = true
	status_label.text = tr("status_reset")
	_update_controls()
	board.queue_redraw()


func _on_text_changed() -> void:
	if program_started and not running:
		_reset()


func _prepare() -> bool:
	if program_started:
		return true
	engine.load_level(LEVELS[level_index])
	if not engine.start(editor.text):
		status_label.text = engine.error
		return false
	program_started = true
	editor.editable = false
	return true


func _step() -> void:
	if not _prepare():
		return
	_apply_step()


func _apply_step() -> bool:
	var result: String = engine.step()
	board.queue_redraw()
	match result:
		"moved":
			status_label.text = tr("status_moving") % engine.moves
			return true
		"won":
			status_label.text = tr("status_won") % engine.moves
			next_button.disabled = level_index == LEVELS.size() - 1
			if next_button.disabled:
				status_label.text += " " + tr("status_all_won")
		"done":
			status_label.text = tr("status_done")
		"error":
			status_label.text = engine.error
	program_started = false
	editor.editable = true
	step_button.disabled = true
	run_button.disabled = true
	return false


func _run() -> void:
	if not _prepare():
		return
	running = true
	generation += 1
	var run_generation := generation
	_update_controls()
	while run_generation == generation:
		if not _apply_step():
			break
		await get_tree().create_timer(0.18).timeout
	if run_generation == generation:
		running = false
		_update_controls()


func _update_controls() -> void:
	run_button.disabled = running or (not program_started and (engine.finished or engine.moves > 0))
	step_button.disabled = run_button.disabled


func _next_level() -> void:
	if level_index < LEVELS.size() - 1:
		level_index += 1
		_load_level()


func _example(example_number: int) -> String:
	var words: Dictionary = engine.command_words()
	match example_number:
		1:
			return "%s 2\n# %s" % [words.RIGHT, tr("example_1_comment")]
		2:
			return "# " + tr("example_2_comment")
		3:
			return "%s 5\n  %s\n  # %s\n%s" % [words.REPEAT, words.RIGHT, tr("example_3_comment"), words.END]
		4:
			return "# %s\n%s %s_%s %s\n  # %s\n%s\n  %s\n%s" % [
				tr("example_4_comment_1"), words.IF, words.WALL, words.RIGHT, words.THEN,
				tr("example_4_comment_2"), words.ELSE, words.RIGHT, words.END,
			]
	return ""
