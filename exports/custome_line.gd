extends Node2D


var point_list = []
var can_boom = 0
var is_in_circle = false
var empty_zone = preload("res://Scenes/empty_zone.tscn")

var current_char = 0

func make_char(char_id):
	current_char = char_id
	if char_id == 1:
		$Bullet/Area2D/Bullet.play("Gojo")
	else:
		$Bullet/Area2D/Bullet.play("Koro")
# Called when the node enters the scene tree for the first time.
func _ready():
	$Bullet/Area2D/Bullet.play()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if len(point_list) != 0:
		$Line2D.add_point(point_list[0])
		$Bullet.position.x = point_list[0].x
		$Bullet.position.y = point_list[0].y
		point_list.pop_front()
	else:
		$Bullet.visible = false
	pass
	
func create_line(points):
	$Line2D.clear_points()
	point_list = points
	$Bullet.visible = true
	$Bullet/Area2D/Bullet.play()
	can_boom = 0
	is_in_circle = false

func create_empty_zone(empty_pos):
	var new_empty_zone = empty_zone.instantiate()
	new_empty_zone.position = empty_pos
	add_child(new_empty_zone)

func _on_area_2d_area_entered(area):
	if len($Line2D.points) == 0:
		return
	if area.get_parent().is_in_group("Character"):
		print(area.get_parent().char_id)
		if area.get_parent().char_id != current_char:
			area.get_parent().die()
			point_list = []
	
	if area.get_parent().is_in_group("EmptyZone"):
		can_boom += 1
	if area.get_parent().is_in_group("Circle"):
		if can_boom == 0:
			create_empty_zone(point_list[0])
			point_list = []
		else:
			is_in_circle = true
	pass # Replace with function body.
	
	

func get_point_list():
	return point_list


func _on_area_2d_area_exited(area):
	if area.get_parent().is_in_group("EmptyZone"):
		can_boom -= 1
		can_boom = max(can_boom, 0)
		if can_boom == 0 and is_in_circle:
			create_empty_zone(point_list[0])
			point_list = []
	if area.get_parent().is_in_group("Circle"):
		is_in_circle = false
	pass # Replace with function body.
