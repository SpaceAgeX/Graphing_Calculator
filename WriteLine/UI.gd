extends Control


export var SCALE = 16
export var lineEquationOpen = false
export (PackedScene) var Line

var full_line = PoolVector2Array()
var Point = Vector2.ZERO
var Lines = PoolVector3Array()
var LineCount = 0

onready var Slope = $LineEquation/Slope/SpinBox
onready var Y_int = $LineEquation/Y_Int/SpinBox
onready var Form = $Options/Form
onready var PointX = $LineEquation/Point/SpinBoxX
onready var PointY = $LineEquation/Point/SpinBoxY
func _ready():
	for x in range(1, 4):
		get_node("Lines/Equation" + str(x)).text = ""
	$Line2D.points = plotPointsSlopeInt(Slope.value, Y_int.value)
func _process(_delta):
	$Coordinates/Label.text = "(" + str(int(get_global_mouse_position().x/SCALE))+ ", " + str(int(-get_global_mouse_position().y/SCALE)) + ")"
	
	if Form.selected == 0:
		display_slope_int()
	elif Form.selected == 1:
		display_point_slope()
	#else:
		#pass
	$Lines/Equation.text = $LineEquation/Equation.text
	
func get_symbol(number):
	if number/(abs(number)+ 1) < 0:
		return " - "
	else: 
		return " + "

	
		
		
func plotPointsSlopeInt(slope, y_int):
	var y = 0
	var line = PoolVector2Array()
	get_node("../Sprite").visible = false
	for x in range(-500, 500):
			y = (slope * x + y_int * SCALE) 
			line.append(Vector2(x , -y))
	return line
func PlotPointsPointSlope(pointX, pointY, slope):
	var y = 0
	var line = PoolVector2Array()
	get_node("../Sprite").visible = true
	get_node("../Sprite").position = Vector2(pointX * SCALE , -pointY * SCALE)
	for x in range(-500, 500):
		y  = (slope * (x - pointX * SCALE)) +  pointY * SCALE
		line.append(Vector2(x , -y))
	return line
func check_slope():
	$LineEquation/Slope.visible = Form.selected != 2
func check_y_int():
	$LineEquation/Y_Int.visible = Form.selected == 0
func check_point():
	$LineEquation/Point.visible = Form.selected == 1
func _on_Button2_toggled(button_pressed):
	if button_pressed:
		$AnimationPlayer.play("Popup")
	else:
		$AnimationPlayer.play("Minimize")
func _on_SpinBox_value_changed(_value):
	prep_line()
	if $Options/Form.selected == 0:
		$Line2D.points = plotPointsSlopeInt(Slope.value, Y_int.value)
	elif $Options/Form.selected == 1:
		$Line2D.points = PlotPointsPointSlope(PointX.value, PointY.value, Slope.value)
func _on_SpinBoxX_value_changed(_value):
	$Line2D.points = PlotPointsPointSlope(PointX.value, PointY.value, Slope.value)
func _on_SpinBoxY_value_changed(_value):
	$Line2D.points = PlotPointsPointSlope(PointX.value, PointY.value, Slope.value)
func display_point_slope():
	$LineEquation/Equation.text = "y" + get_symbol(PointY.value) + str(abs(PointY.value)) + " = " + str(Slope.value) + "(" + "x" + get_symbol(-PointX.value) + str(abs(PointX.value)) + ")"
func display_slope_int():
	$LineEquation/Equation.text = "y =" + str(Slope.value) + "x" + get_symbol(Y_int.value) + str(abs(Y_int.value))
func _on_OptionButton_item_selected(_index):
	if lineEquationOpen:
		check_point()
		check_slope()
		check_y_int()
	prep_line()
	if $Options/Form.selected == 1:
		$Line2D.points = PlotPointsPointSlope(PointX.value, PointY.value, Slope.value)
	else:
		$Line2D.points = plotPointsSlopeInt(Slope.value, Y_int.value)

func _on_OptionsButton_toggled(button_pressed):
	if button_pressed:
		$AnimationPlayer.play_backwards("Option_minimize")
	else: 
		$AnimationPlayer.play("Option_minimize")
func prep_line():
	$Line2D.clear_points()
func _on_TextureButton_pressed():
	if $Options/Form.selected == 0:
		Lines.append(Vector3(Slope.value, Y_int.value , 0))
	elif $Options/Form.selected == 1:
		Lines.append(Vector3(PointX.value, PointY.value , Slope.value))
	var a = Line.instance()
	$Line.add_child(a)
	a.position = $Line2D.position
	if $Options/Form.selected == 0:
		a.points = plotPointsSlopeInt(Lines[LineCount].x, Lines[LineCount].y)
	elif $Options/Form.selected == 1:
		a.points = PlotPointsPointSlope(Lines[LineCount].x, Lines[LineCount].y, Lines[LineCount].z)
	a.default_color = Color(rand_range(0, 1), rand_range(0, 1), rand_range(0, 1))
	a.ID = LineCount
	LineCount += 1
	$Lines/Add.disabled = LineCount >= 3
	display_lines()
func display_lines():
	for x in range(1, 4):
		if get_node("Lines/Equation" + str(x)).text == "":
			continue
		else:
			get_node("Lines/Equation" + str(x)).text = ""
		
	if LineCount != 0:
		if $Options/Form.selected == 0:
			for x in range(0, LineCount):
				if get_node("Lines/Equation" + str(x + 1)).text != "":
					continue
				else: 
					get_node("Lines/Equation" + str(x + 1)).text = "y = " + str(Lines[x].x) + "x" + get_symbol(Lines[x].y) + str(stepify(abs(Lines[x].y), 0.01))
					get_node("Lines/Line" + str(x + 1)).visible = true
					
		elif $Options/Form.selected == 1:
			for x in range(0, LineCount):
				if get_node("Lines/Equation" + str(x + 1)).text == "":
					get_node("Lines/Equation" + str(x + 1)).text = "y" + get_symbol(-Lines[x].y) + str(stepify(abs(Lines[x].y), 0.01)) +  " = "  + str(stepify(Lines[x].z, 0.01)) + "( x " + get_symbol(-Lines[x].x) + str(stepify(abs(Lines[x].x), 0.01)) + ")"
					get_node("Lines/Line" + str(x + 1)).visible = true
				else:
					continue


		
func _on_Line1_pressed():
	get_node("Lines/Equation1").text = "y = " + str(Lines[0].x) + "x" + get_symbol(Lines[0].y) + str(abs(Lines[0].y))

func _on_Line2_pressed():
	get_node("Lines/Equation2").text = "y = " + str(Lines[1].x) + "x" + get_symbol(Lines[1].y) + str(abs(Lines[1].y))

func _on_Line3_pressed():
	get_node("Lines/Equation3").text = "y = " + str(Lines[2].x) + "x" + get_symbol(Lines[2].y) + str(abs(Lines[0].y))

