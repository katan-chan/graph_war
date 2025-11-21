extends Node2D

var decart_node
var char_id
# Called when the node enters the scene tree for the first time.
func _ready():
	decart_node = get_tree().get_first_node_in_group("decart")
	var start_pos_x = randi_range(-400, 400)
	var start_pos_y = randi_range(-100, 100)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("Fire"):
		decart_node.execute()

func die():
	$CharacterBody2D/AnimatedSprite2D.frame += 2

func set_avt(avt_id):
	$CharacterBody2D/AnimatedSprite2D.frame = avt_id
