extends Node2D

export(PackedScene) var Point

func _ready():
	$Line2D.points = generate_circle_polygon(100, 360, Vector2(0,0))
	drawShape(3)
func _on_Slider_value_changed(value):
	drawShape(value)
		
func drawShape(points):
	var polygon = PoolVector2Array()
	for i in range(0, len($Points.get_children())):
		$Points.get_children()[i].queue_free()
	$Polygon2D.polygon = PoolVector2Array()
	var angle_distance = 0
	angle_distance = 360/points
	for j in range(0, points):
		var a = Point.instance()
		a.position.x = $Line2D.points[angle_distance * j].x
		a.position.y = $Line2D.points[angle_distance * j].y
		$Points.add_child(a)
		polygon.append(Vector2($Line2D.points[angle_distance * j].x,$Line2D.points[angle_distance * j].y))
	$Polygon2D.polygon = polygon
func generate_circle_polygon(radius: float, num_sides: int, position: Vector2) -> PoolVector2Array:
	var angle_delta: float = (PI * 2) / num_sides
	var vector: Vector2 = Vector2(radius, 0)
	var line: PoolVector2Array

	for _i in num_sides:
		line.append(vector + position)
		vector = vector.rotated(angle_delta)

	return line





func _on_SizeSlider_value_changed(value):
	$Line2D.points = generate_circle_polygon(value, 360, Vector2(0,0))
	drawShape($UI/Points/Slider.value)
