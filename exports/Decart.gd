extends Node2D

var input_node
var current_char_pos = Vector2(0, 0)
var O = Vector2(0, 0)

var world_node
var all_char_list = []

var current_turn = 0
var can_change_turn = false

var map
func _ready():
	map = get_tree().get_first_node_in_group("Map")
	input_node = get_tree().get_first_node_in_group("input")
	world_node = get_tree().get_first_node_in_group("World")
	
	var all_char = load_file("character_map.txt").split('\n')
	for char in all_char:
		if len(char) == 0:
			break
		var splited_char = char.split(' ')
		var pos_x = int(splited_char[0])
		var pos_y = int(splited_char[1])
		all_char_list.append(Vector2(pos_x, pos_y))
	
	make_char_turn(current_turn)

func make_char_turn(char_id = 0):
	print("Current turn", char_id)
	map.make_turn(char_id)
	var content = ""
	content += str(all_char_list[char_id].x) + " " + str(all_char_list[char_id].y)
	save_file(content, "current_char.txt")
	
	$CustomeLine.make_char(current_turn)
	
func save_file(content, part="input.txt"):
	var file = FileAccess.open(part, FileAccess.WRITE)
	file.store_string(content)

func load_file(part = "output.txt"):
	var file = FileAccess.open(part, FileAccess.READ)
	var content = file.get_as_text()
	return content

func execute():
	O = world_node.O
	var output = []
	var function = input_node.get_node("input_functions").text
	save_file(function)
	var status = OS.execute("python", ["script.py"], output, true)
	var content = load_file()
	if content == "False":
		return
	var list_all_points = []
	var current_char = load_file("current_char.txt").split(' ')
	current_char_pos = Vector2(int(current_char[0]), int(current_char[1]))
	for pos in content.split('\r'):
		if len(pos) == 1:
			break
		var pos_x = float(pos.split(' ')[0])# + current_char_pos.x
		var pos_y = float(pos.split(' ')[1])# + current_char_pos.y
		if current_turn == 0 and pos_x < current_char_pos.x:
			continue
		
		if current_turn == 1 and pos_x > current_char_pos.x:
			continue
		list_all_points.append(Vector2(pos_x, pos_y))
	if current_turn == 1:
		list_all_points.reverse()
	$CustomeLine.create_line(list_all_points)
	input_node.clear_content()
	
	can_change_turn = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if can_change_turn and len($CustomeLine.get_point_list()) == 0:
		current_turn = 1 - current_turn
		make_char_turn(current_turn)
		can_change_turn = false
	pass
