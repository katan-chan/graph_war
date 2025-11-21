extends Node2D

var Circle = preload("res://Scenes/circle.tscn")
var Character = preload("res://Scenes/characters.tscn")

var all_names = ["KORO", "GOJO"]

func save_file(content):
	var file = FileAccess.open("input_map.txt", FileAccess.WRITE)
	file.store_string(content)

func load_file(part="input_map.txt"):
	var file = FileAccess.open(part, FileAccess.READ)
	var content = file.get_as_text()
	return content

func _draw():
	draw_circle(Vector2(128, -414), 10, Color.RED)

func _ready():
	var board_width = get_viewport_rect().size.x
	var board_height = get_viewport_rect().size.y
	var O = Vector2(board_width / 2, board_height / 2)
	
	var placed_circle = load_file().split('\n')
	var new_circle = Circle.instantiate()
	var circle_R = $Circle/Area2D/CollisionShape2D.get_shape().radius
	
	var NUM_FRAME = 4
	var appeared = []
	var i = 0
	for circle in placed_circle:
		if(len(circle) == 0):
			break
		var splitted = circle.split(" ")
		var pos_x = int(splitted[0]) + O.x
		var pos_y = int(splitted[1]) + O.y
		var r = float(splitted[2]) / circle_R
		var c_pos = Vector2(pos_x, pos_y)
		
		var frame_id = randi_range(0, NUM_FRAME - 1)
		while frame_id in appeared:
			frame_id = randi_range(0, NUM_FRAME - 1)
		appeared.append(frame_id)
		if len(appeared) == NUM_FRAME:
			appeared = []
		
		if i == 0:
			$Circle.set_frame(frame_id)
			$Circle.position = c_pos
			$Circle.scale.x = r
			$Circle.scale.y = r
			$Circle.show()
		else:
			new_circle = Circle.instantiate()
			new_circle.set_frame(frame_id)
			new_circle.position = c_pos
			new_circle.scale.x = r
			new_circle.scale.y = r
			add_child(new_circle)
		
		i += 1
	
	var placed_char = load_file("character_map.txt").split('\n')
	var char_id = 0
	for char in placed_char:
		if(len(char) == 0):
			break
		var splitted = char.split(" ")
		var pos_x = int(splitted[0]) + O.x
		var pos_y = int(splitted[1]) + O.y
		var frame_id = int(splitted[2])
		var c_pos = Vector2(pos_x, pos_y)
		var new_char = Character.instantiate()
		new_char.char_id = char_id
		new_char.get_node("CharacterBody2D/AnimatedSprite2D").frame = frame_id
		new_char.position = c_pos
		char_id += 1
		add_child(new_char)
	
	
	pass # Replace with function body.

func make_turn(char_id):
	$NAME/Label.text = "TURN PLAYER " + all_names[char_id]
	$NAME.visible = true
	await get_tree().create_timer(1.0).timeout
	$NAME.visible = false
	pass 
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
