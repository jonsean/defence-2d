extends "res://scenes/constructions/building.gd"

@export var conveyorRange:float = 150.0:
	set(value):
		conveyorRange = value
		_update_radius(value)
		
var radius = conveyorRange

func _ready() -> void:
	pass # Replace with function body.

func _update_radius(r:float):
	radius = r
	if is_node_ready():
		$ConveyorNode.set_range(r)
