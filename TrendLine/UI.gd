extends Control


export var SCALE = 16


func _physics_process(_delta):
	$Coordinates/Label.text = "(" + str(int(get_global_mouse_position().x/SCALE))+ ", " + str(int(-get_global_mouse_position().y/SCALE)) + ")"



	$PopupPanel.visible = true
