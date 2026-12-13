extends Area2D
class_name ConveyorNode

@export var conveyor_width: float = 5.0
@export var conveyor_color: Color = Color(0.023, 0.021, 0.02, 1.0)

var connectedNodes: Array[ConveyorNode]

var conveyorRange:float = 1.0:
	set(value):
		conveyorRange = value
		set_range(value)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if "conveyorRange" in get_parent():
		conveyorRange = get_parent().conveyorRange 
	else:
		conveyorRange = Global.constructConveyorRange

func set_range(radius:float) -> void: 
	$CollisionShape2D.shape.radius = conveyorRange
	if is_node_ready() and get_parent().has_node("ConveyorRangeIndicator"):
		get_parent().get_node("ConveyorRangeIndicator").radius = conveyorRange
		
func makeLines() -> void: 
	for child in $ConnectionsNode2D.get_children():
		$ConnectionsNode2D.remove_child(child)
	for n in connectedNodes:
		var endPoint = n.global_position
		var localEndPoint = endPoint - global_position
		var line = Line2D.new()
		$ConnectionsNode2D.add_child(line)
		line.add_point(Vector2(0,0))
		line.add_point(localEndPoint)
		line.width = conveyor_width
		line.default_color = conveyor_color
		line.z_index = -1
		
func _on_area_entered(area: Area2D) -> void:
	if get_parent().active: 
		if area is ConveyorNode and area.get_parent().active:
			connectedNodes.append(area)
			makeLines()
