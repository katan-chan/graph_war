extends Node2D

var circle_r
var world_node
var O = Vector2(0, 0)

var circle

func save_file(content, part = "input_map.txt"):
	var file = FileAccess.open(part, FileAccess.WRITE)
	file.store_string(content)

func load_file():
	var file = FileAccess.open("output.txt", FileAccess.READ)
	var content = file.get_as_text()
	return content

func _ready():
	var board_width = get_viewport_rect().size.x
	var board_height = get_viewport_rect().size.y
	circle_r = $circles/Circle/Area2D/CollisionShape2D.get_shape().radius
	O = Vector2(board_width / 2, board_height / 2)
	
	$characters/Characters.set_avt(1)
	$characters/Characters2.set_avt(0)
	
	var circle_content = ""
	for circle in $circles.get_children():
		var circle_pos = circle.position
		var r = circle_r * circle.scale.x
		circle_content += str(circle_pos.x - O.x) + " " + str(circle_pos.y - O.y) + " " + str(r)
		circle_content += "\n"
	save_file(circle_content)
	
	var char_content = ""
	for char in $characters.get_children():
		var char_pos = char.position
		char_content += str(char_pos.x - O.x) + " " + str(char_pos.y - O.y) + " " + str(char.get_node("CharacterBody2D/AnimatedSprite2D").frame)
		char_content += "\n"

	save_file(char_content, "character_map.txt")
	pass # Replace with function body.
