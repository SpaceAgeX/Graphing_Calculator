extends Node2D

var SCALE = 16

var click = 0

var polygon = PoolVector2Array()
var line = PoolVector2Array()

var all_points = false

var lengthA = 0
var lengthB = 0
var lengthC = 0

var angleA = 0
var angleB = 0
var angleC = 0

func _physics_process(_delta):
	if click > 2:
		click = 0
	if Input.is_action_just_pressed("Click"):
		
		if not $UI/Point3.visible:
			$UI/Point3.position = Vector2(stepify(get_global_mouse_position().x, SCALE), stepify(get_global_mouse_position().y, SCALE))
		
		if not $UI/Point2.visible:
			$UI/Point2.position = Vector2(stepify(get_global_mouse_position().x, SCALE), stepify(get_global_mouse_position().y, SCALE))
		
		if click == 2:
			all_points = true 
			print(click)
			$UI/Point3.visible = true
			$UI/Point3.position = Vector2(stepify(get_global_mouse_position().x, SCALE), stepify(get_global_mouse_position().y, SCALE))
			click += 1
		elif click == 1:
			print(click)
			$UI/Point2.visible = true
			$UI/Point2.position = Vector2(stepify(get_global_mouse_position().x, SCALE), stepify(get_global_mouse_position().y, SCALE))
			click += 1
		elif click == 0:
			print(click)
			$UI/Point1.visible = true
			$UI/Point1.position = Vector2(stepify(get_global_mouse_position().x, SCALE), stepify(get_global_mouse_position().y, SCALE))
			
			click += 1
			
		polygon = PoolVector2Array()
		line =  PoolVector2Array()
		
		line.append($UI/Point1.position)
		line.append($UI/Point2.position)
		line.append($UI/Point3.position)
		line.append($UI/Point1.position)
		
		polygon.append($UI/Point1.position)
		polygon.append($UI/Point2.position)
		polygon.append($UI/Point3.position)
		$Line2D.points = line
		$Polygon2D.polygon = polygon
		if all_points:
			getLength()
			getAngle()
			check()
func getLength():
	lengthA = $UI/Point2.position.distance_to($UI/Point3.position)
	lengthB = $UI/Point1.position.distance_to($UI/Point3.position)
	lengthC = $UI/Point2.position.distance_to($UI/Point1.position)
	
	$UI/Stats/Lengths.text = "Length:\nA: " + str(stepify(lengthA/16,1)) +"\nB: "+ str(stepify(lengthB/16,1)) + "\nC: " + str(stepify(lengthC/16,1))
func getAngle():
	if lengthA == 0 or lengthB==0 or lengthC==0:
		$UI/Stats/Angle.text = "Angle:\nERROR"
		return
	angleA = rad2deg(acos(((pow(lengthB,2) + pow(lengthC,2)) - pow(lengthA,2))/(2*lengthB*lengthC)))
	angleB = rad2deg(acos(((pow(lengthA,2) + pow(lengthC,2)) - pow(lengthB,2))/(2*lengthA*lengthC)))
	angleC = rad2deg(acos(((pow(lengthA,2) + pow(lengthB,2)) - pow(lengthC,2))/(2*lengthA*lengthB)))
	$UI/Stats/Angle.text = "Angle:\nA: " + str(stepify(angleA,1)) +"°\nB: "+ str(stepify(angleB,1)) + "°\nC: " + str(stepify(angleC,1)) + "°"
func check():
	if (angleA + angleB + angleC) >= 179 and (angleA + angleB + angleC) <= 181:
		$UI/Check/Check.add_color_override("font_color",Color(0,1,0))
	else:
		$UI/Check/Check.add_color_override("font_color",Color(1,0,0))
