extends Node2D

var circle_R 

# Called when the node enters the scene tree for the first time.
func _ready():
	circle_R = $Area2D/CollisionShape2D.get_shape().radius
	pass # Replace with function body.

func set_frame(frame_id):
	$Area2D/AnimatedSprite2D.frame = frame_id
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_area_2d_area_entered(area):
	if area.get_parent().is_in_group("Bullet"):

		pass # Replace with function body.
