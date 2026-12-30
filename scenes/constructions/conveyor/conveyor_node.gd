extends Area2D
class_name ConveyorNode

@export var conveyor_width: float = 5.0
@export var conveyor_color: Color = Color(0.023, 0.021, 0.02, 1.0)
@export var conveyor_speed: float = 30

var connectedNodes: Array[ConveyorNode]
var resource_queue: Array[MinedResource]
var resource_in_queue: Array[MinedResource]
var node_paths: Array[Array]
var node_id: int = 0
var full: bool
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
	register_node(self)


func register_node(node: ConveyorNode) -> void:
	if not node.is_inside_tree():
		await node.tree_entered
	await get_tree().process_frame
	Global.conveyorNodes.append(self)
	node_id = Global.nodeCount
	Global.nodeCount = Global.nodeCount + 1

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

func update_node_paths() -> void:
	node_paths.clear()
	var nodes : Array[ConveyorNode]= Global.conveyorNodes
	for n in nodes:
		# Something wrong with self? 
		var path = find_shortest_route(self, n)
		node_paths.append(path)
		
# Not currently working 
func find_shortest_route(start: Node, goal: Node) -> Array[Node]:
	if not is_instance_valid(start) or not is_instance_valid(goal):
		return []
	if start == goal:
		return [start]

	var queue: Array[Node] = [start]
	var came_from: Dictionary = {start: null}
	var head := 0

	while head < queue.size():
		var current := queue[head]
		head += 1

		if current == goal:
			return _reconstruct_path(came_from, goal)

		# Replace `connected_nodes` with whatever property/method your transport node uses
		for neighbor: Node in current.connectedNodes:
			if not is_instance_valid(neighbor):
				continue
			if not came_from.has(neighbor):
				came_from[neighbor] = current
				queue.append(neighbor)

	return []
func _reconstruct_path(came_from: Dictionary, goal: Node) -> Array[Node]:
	var path: Array[Node] = []
	var curr: Variant = goal
	while curr != null:
		path.append(curr)
		curr = came_from[curr]
	path.reverse()
	return path
	
func _on_area_entered(area: Area2D) -> void:
	if get_parent().active: 
		if area is ConveyorNode and area.get_parent().active:
			connectedNodes.append(area)
			makeLines()
			update_node_paths()


func _on_tree_exiting() -> void:
	Global.conveyorNodes.erase(self)
