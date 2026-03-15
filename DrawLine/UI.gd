extends Control



export var SCALE = 16

var line_start_position = Vector2(0,0)
var line_end_position = Vector2(0,0)
var started = false
var slope_rise = 0
var slope_run = 0
var y_int = 0
var y_int_symbol = " + "
var symbol = ""
var GCF = 0
var slope = 0

var full_line:PoolVector2Array = PoolVector2Array()

func _physics_process(_delta):
	
	$Label.text = "(" + str(int(get_global_mouse_position().x/SCALE))+ ", " + str(int(-get_global_mouse_position().y/SCALE)) + ")"
	
	drawline()



func Calculate():
	get_slope()
	
	get_neg_or_pos()
	GCF = gcd(slope_rise, slope_run)
	
	if abs(slope_run) == 0 or GCF == 0:
		$LineEquation/LineEquation.text = "ERROR"
		view_fraction(false)
		$Line2D/FullLine.visible = false
	else: 
		$Line2D/FullLine.visible = true
		get_y_int()
		slope_rise = abs(slope_rise/GCF)
		slope_run = abs(slope_run/GCF)
		if slope_run == 1:
			view_fraction(false)
			$LineEquation/LineEquation.text = "y =" + symbol + str(slope_rise) +"x" + y_int_symbol + str(y_int)
		else:
			$LineEquation/Fraction/Rise.text = str(slope_rise)
			$LineEquation/Fraction/Run.text = str(slope_run)
			view_fraction(true)
			$LineEquation/LineEquation.text = "y =" + symbol + "   x" + y_int_symbol + str(y_int)
			
func drawline():
	
	if Input.is_action_just_pressed("Click"):
		if line_start_position == Vector2.ZERO:
			line_start_position.x = stepify(get_global_mouse_position().x, SCALE)
			line_start_position.y = stepify(get_global_mouse_position().y, SCALE)
			started = true
			
		if line_end_position != Vector2.ZERO and started:
			started = false
			$LineEquation.visible = true
			plot_points()
			
		
	if line_start_position != Vector2.ZERO and started :
		line_end_position.x = stepify(get_global_mouse_position().x, SCALE)
		line_end_position.y = stepify(get_global_mouse_position().y, SCALE)
		Calculate()
		
		started = true
	if Input.is_action_just_pressed("RightClick"):
			GCF = 0
			y_int = 0
			$LineEquation.visible = false
			line_end_position = Vector2.ZERO
			line_start_position = Vector2.ZERO
			$Point1.visible = false
			$Point2.visible = false
			full_line = PoolVector2Array()
			$Line2D/FullLine.clear_points()
	$Line2D.points = [line_start_position, line_end_position]
func get_neg_or_pos():
	var rise = -slope_rise / (abs(slope_rise) + 1)
	var run = slope_run / (abs(slope_run) +1)
	
	if rise * run < 0:
		symbol = "-"
	else:
		symbol = " "
func gcd(a: int, b: int) -> int:
	return a if b == 0.0 else gcd(b, a % b)
			
func view_fraction(visible):
	$LineEquation/Fraction/Rise.visible = visible
	$LineEquation/Fraction/Run.visible = visible
	$LineEquation/Fraction/Label.visible = visible
func get_slope():
	slope_rise = (line_start_position.y - line_end_position.y)/SCALE
	slope_run = (line_start_position.x - line_end_position.x)/SCALE
func get_y_int():
	if line_start_position.x == 0 or slope_run == 0:
		y_int = 0
	else:
		slope = -slope_rise/slope_run
		
		
		#b = y -(x * m)

		y_int = (-line_end_position.y/ SCALE) - (slope * (line_end_position.x / SCALE))
		y_int = stepify(y_int, 0.1)
		if y_int/(abs(y_int)+ 1) < 0:
			y_int_symbol = " "
		else: 
			y_int_symbol = " + "
func plot_points():
	$Point1.visible = true
	$Point2.visible = true
	
	$Point1.global_position = line_start_position
	$Point2.global_position = line_end_position
	var y = 0
	for x in range(-500, 500):
		y = (slope * (x) + y_int *SCALE) 
		#print((Vector2(x , -y)))
		full_line.append(Vector2(x , -y))
		$Line2D/FullLine.points = full_line

