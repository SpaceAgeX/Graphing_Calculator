extends NinePatchRect






func _on_Slider_value_changed(value):
	$SpinBox.value = value


func _on_SpinBox_value_changed(value):
	$SizeSlider.value = value
