extends Control




var SCALE = 16


func _physics_process(delta):
	$NinePatchRect/Label.text = "(" + str(int(get_global_mouse_position().x/SCALE))+ ", " + str(int(-get_global_mouse_position().y/SCALE)) + ")"
