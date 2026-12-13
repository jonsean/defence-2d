extends CenterContainer

@export var building_scene: PackedScene
@onready var building_container: MarginContainer = $MarginContainer
var building_instance: StaticBody2D

signal building_clicked(building_scene: PackedScene)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	building_instance = building_container.get_child(0)

func set_building(building: PackedScene):
	building_scene = building
	for child in building_container.get_children():
		child.queue_free()
	building_instance = building_scene.instantiate()
	building_container.add_child(building_instance)

func _on_button_pressed() -> void:
	print("building selction ")
	#building_clicked.emit(building_scene) # Nothings connected to this currently
	Events.construct_in_placement.emit(building_scene)
	#building_instance.set_placement_mode()
	
