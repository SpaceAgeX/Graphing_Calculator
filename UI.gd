extends Control

var SCALE = 16

func _physics_process(delta):
	$Coordinates/Label.text = "(" + str(int(get_global_mouse_position().x/SCALE))+ ", " + str(int(-get_global_mouse_position().y/SCALE)) + ")"


func _on_Slider_value_changed(value):
	$Points/SpinBox.value = value


func _on_SpinBox_value_changed(value):
	$Points/Slider.value = value
