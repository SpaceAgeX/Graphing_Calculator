extends Node2D


onready var a = 1
onready var b = 1
onready var c = 1

func ready():
	update()

func _draw():
	print(Vector3(a,b,c))
	for i in range(1000):
		draw_line(Vector2(a*i, b*sin(c*i)), Vector2(a*(i+1), b*sin(c*(i+1))), ColorN("slateblue"), 1)

func _on_a_slider_value_changed( value ):
	a = value
	update()

func _on_b_slider_value_changed( value ):
	b = value
	update()

func _on_c_slider_value_changed( value ):
	c = value
	update()
