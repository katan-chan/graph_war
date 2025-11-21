extends Node2D

var decart
func _ready():
	decart = get_tree().get_first_node_in_group("decart")
	pass
	#if !OS.has_feature("standalone"): # if NOT exported version
	#	interpreter_path = ProjectSettings.globalize_path("res://PythonFiles/venv/bin/python3.10")
	#	script_path = ProjectSettings.globalize_path("res://PythonFiles/notify.py")


func _on_button_pressed():
	decart.execute()
	pass # Replace with function body.

func clear_content():
	$input_functions.text = ""
