extends "res://scenes/constructions/building.gd"

var targetPriority = 3
var resources: Array[ResourceBase]
var connectable = true
@export var conveyorRange = 100.0
@export var resourceRange = 30.0
@export var resourceScene:PackedScene
@export var floatLabel: PackedScene
var mineSpeed = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ConveyorNode.set_range(conveyorRange)
	$RangeIndicator.radius = conveyorRange
	$ResDetectionArea/CollisionShape2D.shape.radius = resourceRange
	valid_placement_location = false
	$MineTimer.wait_time = mineSpeed * Global.mineSpeedMultiplier

func activate() -> void:
	super()
	Global.mines += 1
	print("mine placed")

func mineResources() -> void: 
	if $ConveyorNode.full:
		return
	var resource = resourceScene.instantiate()
	resource.currentNode = $ConveyorNode
	$ConveyorNode.resource_queue.append(resource)
	Events.added_mined_resource.emit(resource)
	Global.laStandby.append(resource)
	
func _on_res_detection_area_body_entered(body: Node2D) -> void:
	if body is ResourceBase:
		resources.append(body)
		valid_placement_location = true

func _on_res_detection_area_body_exited(body: Node2D) -> void:
	if body is ResourceBase:
		resources.erase(body)
		if resources.size()<1:
			valid_placement_location = false

func _on_mine_timer_timeout() -> void:
	if active:
		mineResources()
		if floatLabel:
			var floatLableInstance = floatLabel.instantiate()
			add_child(floatLableInstance)
			floatLableInstance.text = "La"
			
func _exit_tree() -> void:
	super()
	if placed:
		Global.mines -= 1
	
	
