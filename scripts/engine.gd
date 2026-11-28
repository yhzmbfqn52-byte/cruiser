extends RefCounted

const SIZE := 16
const MAX_STEPS := 1000
const MAX_CONTROL_OPERATIONS := 10000
const COMMAND_WORDS := {
	"en": {"RIGHT": "RIGHT", "LEFT": "LEFT", "UP": "UP", "DOWN": "DOWN", "REPEAT": "REPEAT", "IF": "IF", "THEN": "THEN", "ELSE": "ELSE", "END": "END", "WALL": "WALL"},
	"nl": {"RIGHT": "RECHTS", "LEFT": "LINKS", "UP": "OMHOOG", "DOWN": "OMLAAG", "REPEAT": "HERHAAL", "IF": "ALS", "THEN": "DAN", "ELSE": "ANDERS", "END": "EINDE", "WALL": "MUUR"},
	"fr": {"RIGHT": "DROITE", "LEFT": "GAUCHE", "UP": "HAUT", "DOWN": "BAS", "REPEAT": "REPETER", "IF": "SI", "THEN": "ALORS", "ELSE": "SINON", "END": "FIN", "WALL": "MUR"},
	"de": {"RIGHT": "RECHTS", "LEFT": "LINKS", "UP": "HOCH", "DOWN": "RUNTER", "REPEAT": "WIEDERHOLE", "IF": "WENN", "THEN": "DANN", "ELSE": "SONST", "END": "ENDE", "WALL": "WAND"},
}
const DIRECTIONS := {
	"RECHTS": Vector2i.RIGHT,
	"LINKS": Vector2i.LEFT,
	"OMHOOG": Vector2i.UP,
	"OMLAAG": Vector2i.DOWN,
}

var position := Vector2i.ZERO
var goal := Vector2i.ZERO
var obstacles: Array = []
var obstacle_types: Dictionary = {}
var frames: Array = []
var moves := 0
var finished := false
var error := ""
var _lines: PackedStringArray
var _line_index := 0


func load_level(level: Dictionary) -> void:
	position = level.start
	goal = level.goal
	obstacles = []
	obstacle_types = {}
	for kind in ["obstacles", "rocks", "animals"]:
		for cell in level.get(kind, []):
			obstacles.append(cell)
			obstacle_types[cell] = kind
	frames.clear()
	moves = 0
	finished = false
	error = ""


func start(source: String) -> bool:
	_lines = source.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	_line_index = 0
	error = ""
	var program := _parse_block(false)
	if not error.is_empty():
		return false
	if program.is_empty():
		error = tr("error_empty")
		return false
	frames = [{"nodes": program, "index": 0, "remaining": 1}]
	moves = 0
	finished = false
	return true


func _parse_block(nested: bool, depth: int = 0) -> Array:
	var nodes: Array = []
	var words := command_words()
	while _line_index < _lines.size():
		var line_number := _line_index + 1
		var line := _lines[_line_index].strip_edges().to_upper()
		if line.is_empty() or line.begins_with("#"):
			_line_index += 1
			continue
		if line == words.ELSE or line == words.END:
			if not nested:
				error = tr("error_unexpected") % [line_number, line]
			return nodes
		var parts := line.split(" ", false)
		_line_index += 1
		var direction := _direction_for_word(parts[0], words)
		if not direction.is_empty():
			if parts.size() > 2 or (parts.size() == 2 and not parts[1].is_valid_int()):
				error = tr("error_move_syntax") % [line_number, words.RIGHT]
				return []
			var count := int(parts[1]) if parts.size() == 2 else 1
			if count < 1 or count > MAX_STEPS:
				error = tr("error_count") % [line_number, MAX_STEPS]
				return []
			nodes.append({"type": "move", "direction": direction, "count": count})
		elif parts[0] == words.REPEAT:
			if parts.size() != 2 or not parts[1].is_valid_int():
				error = tr("error_repeat_syntax") % [line_number, words.REPEAT]
				return []
			var count := int(parts[1])
			if count < 1 or count > MAX_STEPS:
				error = tr("error_count") % [line_number, MAX_STEPS]
				return []
			if depth >= 32:
				error = tr("error_nested") % line_number
				return []
			var body := _parse_block(true, depth + 1)
			if not error.is_empty():
				return []
			if _line_index >= _lines.size() or _lines[_line_index].strip_edges().to_upper() != words.END:
				error = tr("error_repeat_missing") % [line_number, words.END]
				return []
			_line_index += 1
			nodes.append({"type": "repeat", "count": count, "body": body})
		elif parts[0] == words.IF:
			var has_then: bool = parts.size() == 3 and parts[2] == words.THEN
			if (parts.size() != 2 and not has_then) or not parts[1].begins_with(words.WALL + "_"):
				error = tr("error_if_syntax") % [line_number, words.IF, words.WALL, words.RIGHT, words.THEN]
				return []
			var wall_direction := parts[1].trim_prefix(words.WALL + "_")
			var direction_for_wall := _direction_for_word(wall_direction, words)
			if direction_for_wall.is_empty():
				error = tr("error_if_syntax") % [line_number, words.IF, words.WALL, words.RIGHT, words.THEN]
				return []
			if depth >= 32:
				error = tr("error_nested") % line_number
				return []
			var yes := _parse_block(true, depth + 1)
			if not error.is_empty():
				return []
			var no: Array = []
			if _line_index < _lines.size() and _lines[_line_index].strip_edges().to_upper() == words.ELSE:
				_line_index += 1
				no = _parse_block(true, depth + 1)
				if not error.is_empty():
					return []
			if _line_index >= _lines.size() or _lines[_line_index].strip_edges().to_upper() != words.END:
				error = tr("error_if_missing") % [line_number, words.END]
				return []
			_line_index += 1
			nodes.append({"type": "if", "direction": direction_for_wall, "yes": yes, "no": no})
		else:
			error = tr("error_unknown") % [line_number, parts[0]]
			return []
	return nodes


func command_words() -> Dictionary:
	var locale := TranslationServer.get_locale().substr(0, 2).to_lower()
	return COMMAND_WORDS.get(locale, COMMAND_WORDS.en)


func _direction_for_word(word: String, words: Dictionary) -> String:
	for direction in ["RIGHT", "LEFT", "UP", "DOWN"]:
		if words[direction] == word:
			return {"RIGHT": "RECHTS", "LEFT": "LINKS", "UP": "OMHOOG", "DOWN": "OMLAAG"}[direction]
	return ""


func blocked(direction: String) -> bool:
	var next: Vector2i = position + DIRECTIONS[direction]
	return next.x < 0 or next.y < 0 or next.x >= SIZE or next.y >= SIZE or obstacles.has(next)


# Executes one movement; control structures are evaluated at the current position.
func step() -> String:
	var operations := 0
	while not frames.is_empty():
		operations += 1
		if operations > MAX_CONTROL_OPERATIONS:
			error = tr("error_operations")
			return "error"
		var frame: Dictionary = frames.back()
		if frame.index >= frame.nodes.size():
			frame.remaining -= 1
			if frame.remaining > 0:
				frame.index = 0
			else:
				frames.pop_back()
			continue
		var node: Dictionary = frame.nodes[frame.index]
		if node.type == "move":
			if moves >= MAX_STEPS:
				error = tr("error_max_steps") % MAX_STEPS
				return "error"
			if blocked(node.direction):
				error = tr("error_collision")
				return "error"
			position += DIRECTIONS[node.direction]
			moves += 1
			frame["move_count"] = frame.get("move_count", 0) + 1
			if frame.move_count >= node.count:
				frame.erase("move_count")
				frame.index += 1
			if position == goal:
				finished = true
				return "won"
			return "moved"
		frame.index += 1
		if node.type == "repeat":
			frames.append({"nodes": node.body, "index": 0, "remaining": node.count})
		elif node.type == "if":
			var branch: Array = node.yes if blocked(node.direction) else node.no
			frames.append({"nodes": branch, "index": 0, "remaining": 1})
	return "done"
