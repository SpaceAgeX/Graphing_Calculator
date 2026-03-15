extends Node2D

#(x-h)^{2}/a^{2}+(y-k)^{2}/b^{2}=1

var a = 16
var b = 16

var y_pos = 0
var y_neg = 0

var points_pos =PoolVector2Array()
var points_neg =PoolVector2Array()

func _ready():
	for x in range(-350, 350):
		y_pos = sqrt((1-(pow(x,2)/pow(a,2)))*pow(b,2))
		y_neg = -(sqrt((1-(pow(x,2)/pow(a,2)))*pow(b,2)))
		points_pos.append(Vector2(x, y_pos))
		points_neg.append(Vector2(x, y_neg))
		$UI/Line2D_Positve.points = points_pos
		$UI/Line2D_Negative.points = points_neg
		
		$UI/Point1.global_position.x = 0
		$UI/Point2.global_position.x = 0
		$UI/Point1.global_position.y = 0
		$UI/Point2.global_position.y = 0

func value_changed(value):
	points_pos = PoolVector2Array()
	points_neg = PoolVector2Array()
	for x in range(-400, 400):
		y_pos = sqrt((1-(pow(x,2)/pow($UI/Controls/Horizontal2.value * 16, 2)))*pow($UI/Controls/Vertical2.value * 16, 2))
		y_neg = -(sqrt((1-(pow(x,2)/pow($UI/Controls/Horizontal2.value * 16, 2)))*pow($UI/Controls/Vertical2.value * 16, 2)))
		points_pos.append(Vector2(x, y_pos))
		points_neg.append(Vector2(x, y_neg))
		$UI/Line2D_Positve.points = points_pos
		$UI/Line2D_Negative.points = points_neg
	
	if $UI/Controls/Horizontal2.value > $UI/Controls/Vertical2.value:
		
		$UI/Point1.global_position.x = pow($UI/Controls/Horizontal2.value, 2) - pow($UI/Controls/Vertical2.value, 2)
		$UI/Point1.global_position.y = 0
		$UI/Point2.global_position.x = -(pow($UI/Controls/Horizontal2.value, 2) - pow($UI/Controls/Vertical2.value, 2))
		$UI/Point2.global_position.y = 0
		
	elif $UI/Controls/Horizontal2.value < $UI/Controls/Vertical2.value:
		$UI/Point1.global_position.y = pow($UI/Controls/Horizontal2.value, 2) - pow($UI/Controls/Vertical2.value, 2)
		$UI/Point1.global_position.x = 0
		$UI/Point2.global_position.y = -(pow($UI/Controls/Horizontal2.value, 2) - pow($UI/Controls/Vertical2.value, 2))
		$UI/Point2.global_position.x = 0

	else:
		$UI/Point1.global_position.x = 0
		$UI/Point2.global_position.x = 0
		$UI/Point1.global_position.y = 0
		$UI/Point2.global_position.y = 0
