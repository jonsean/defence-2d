extends "res://scenes/constructions/building.gd"

var targetPriority = 3
var resources: Array[Node2D]
var connectable = true
@export var conveyorRange = 100.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ConveyorNode.set_range(conveyorRange)
	$RangeIndicator.radius = conveyorRange

func mineResources() -> void: 
	pass
	
func _on_res_detection_area_body_entered(body: Node2D) -> void:
	if body is resource_base:
		resources.append(body)


func _on_mine_timer_timeout() -> void:
	if active:
		mineResources()
