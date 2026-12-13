extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global._set_world(self)
	Events.construct_in_placement.connect(construct_in_placement)


func construct_in_placement(building:PackedScene):
	var building_instance = building.instantiate()
	add_child(building_instance)
	building_instance.set_placement_mode()
