extends Node2D
class_name MinedResource

var destinationNode: ConveyorNode
@export var currentNode: ConveyorNode
var nextNode: ConveyorNode
var nextPos:Vector2
var transportPath: Array[Node]
var transportPathIndex = 0
var traveling = false 
var speed=Global.conveyorSpeed * Global.conveyorSpeedMultiplier

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !traveling:
		return
	# If we are very close to target node switch to next node in path
	if global_position.distance_squared_to(nextPos) < 1:
		move_to_next_node()
	# move to next node possition 
	var direction = Vector2(nextPos - global_position).normalized()
	global_position += direction * speed * delta
	
func set_destination(dNode: ConveyorNode) -> void:
	if currentNode == null:
		print("current node is null. Something went very wrong")
		return 
	for tPath in currentNode.node_paths:
		if tPath == null or tPath.is_empty():
			continue
		if tPath[-1] == dNode:
			destinationNode = dNode
			transportPath = tPath
			start_transport_path()
			return
	
func start_transport_path()->void:
	currentNode = transportPath[0]
	global_position = currentNode.global_position
	nextNode = transportPath[1]
	nextPos = nextNode.global_position
	transportPathIndex = 1
	traveling = true
	visible = true
	Global.laStandby.erase(self)
	
func move_to_next_node()-> void:
	# if arrived at destination
	if nextNode == destinationNode: 
		traveling = false
		destinationNode.resource_queue.append(self)
		visible = false
		return 
	# if not arrived 
	# move to current transport node
	currentNode.resource_queue.erase(self)
	currentNode = transportPath[transportPathIndex]
	currentNode.resource_queue.append(self)
	#get index of next node
	transportPathIndex += 1
	# update next node 
	nextNode = transportPath[transportPathIndex]
	# update next tarteted vector 
	nextPos = nextNode.global_position
	
	
	
