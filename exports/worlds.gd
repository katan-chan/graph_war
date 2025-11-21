extends Node2D

var board_width = 0
var board_height = 0
var O = Vector2(0,0)

var offset = 50
# Called when the node enters the scene tree for the first time.
func save_file(content, part="O.txt"):
	var file = FileAccess.open(part, FileAccess.WRITE)
	file.store_string(content)

func load_file(part="input_map.txt"):
	var file = FileAccess.open(part, FileAccess.READ)
	var content = file.get_as_text()
	return content
	
func _ready():
	board_width = get_viewport_rect().size.x
	board_height = get_viewport_rect().size.y
	var content = str(board_width) + ' '+ str(board_height)
	O = Vector2(board_width / 2, board_height / 2)
	save_file(str(O.x) + " " + str(O.y))
	save_file(content, "size.txt")
	print("O", O)
	$Controller.position = O
	#$Decart.create_decart(board_width, board_height)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
