extends Node2D


export(PackedScene) var Point

var SCALE = 16


var Average = Vector2.ZERO
var StandardDeviation = Vector2.ZERO
var Variance = Vector2.ZERO

var Correlation = 0
var A = [] #X difference from Average
var B = [] #Y difference from Average
var ASquared = []
var SumASquared = 0
var BSquared = []
var SumBSquared = 0
var AB = []
var SumAB = 0

var Slope = 0
var Y_int = 0
func _physics_process(_delta):
	if Input.is_action_just_pressed("Click"):
		point()
		
func point():
	if len($Points.get_children()) < 10 :
		var a = Point.instance()
		$Points.add_child(a)
		a.position.x = stepify(get_global_mouse_position().x, SCALE)
		a.position.y = stepify(get_global_mouse_position().y, SCALE)
		#get_node("UI/PopupPanel/Orderd Pair" + str(len($Points.get_children())) + "/X_Value").value = a.position.x
		#get_node("UI/PopupPanel/Orderd Pair" + str(len($Points.get_children())) + "/Y_Value").value = a.position.y
	else:
		
		$Points.get_children()[0].queue_free()
		for j in range(0,len($Points.get_children()) - 1):
			$Points.get_children()[j] =$Points.get_children()[j+1]
		var a = Point.instance()
		$Points.add_child(a)
		a.position.x = stepify(get_global_mouse_position().x, SCALE)
		a.position.y = stepify(get_global_mouse_position().y, SCALE)
	if len($Points.get_children()) > 1:
		regressionLine()
	ShowStats()
func regressionLine():
	A = []
	B = []
	ASquared = []
	BSquared = []
	AB = []
	Average.x = AverageX()
	Average.y = AverageY()
	for i in range(0,len($Points.get_children())):
		A.append($Points.get_children()[i].position.x - Average.x)
		B.append($Points.get_children()[i].position.y - Average.y)
		ASquared.append(pow(A[i], 2))
		BSquared.append(pow(B[i], 2))
		AB.append(A[i] * B[i])
	SumASquared = sum_array(ASquared)
	SumBSquared = sum_array(BSquared)
	SumAB = sum_array(AB)
	if Average.x == 0 or Average.y == 0:
		return
	StandardDeviation.x = SumASquared/Average.x
	StandardDeviation.y = SumBSquared/Average.y
	Variance.x = SumASquared/Average.x
	Variance.y = SumBSquared/Average.y
	Correlation = SumAB/pow(SumASquared * SumBSquared, 0.5)
	Slope = ((StandardDeviation.y/StandardDeviation.x) * Correlation)
	Y_int = (Average.y - Slope * Average.x)
	$Line2D.points = plotPointsSlopeInt(Slope, Y_int)
func plotPointsSlopeInt(slope, y_int):
	var y = 0
	var line = PoolVector2Array()
	y = (slope * -10000 + y_int) 
	line.append(Vector2(-10000 , y))
	y = (slope * 10000 + y_int) 
	line.append(Vector2(10000 , y))
	return line
func AverageX():
	var sum = 0
	for i in range(0,len($Points.get_children())):
		sum += $Points.get_children()[i].position.x
	return sum/len($Points.get_children())
func AverageY():
	var sum = 0
	for i in range(0,len($Points.get_children())):
		sum += $Points.get_children()[i].position.y
	return sum/len($Points.get_children())
func sum_array(array):
	var sum = 0.0
	for element in array:
		sum += element
	return sum
func ShowStats():
	$UI/Stats/StandardDeviation.text = "Stand Dev:(" + str(stepify(StandardDeviation.x,0.01)) +", " + str(stepify(StandardDeviation.y,0.01)) +")"
	$UI/Stats/Correlation.text = "Correlation: " + str(Correlation)
	$UI/Stats/Varience.text = "Varience:(" + str(stepify(Variance.x,0.01)) +", " + str(stepify(Variance.y,0.01)) +")"
	$UI/Stats/Average.text = "Average:(" + str(stepify(Average.x,0.01)) +", " + str(stepify(Average.y,0.01)) +")"
	$UI/Stats/Slope.text = "Slope: " + str(Slope)
	$UI/Stats/Y_Int.text = "y intersept: " + str(-Y_int/16)
