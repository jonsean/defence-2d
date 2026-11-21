extends Control

@export var constructs : Array[PackedScene]
@export var buildingSelectButton: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	populate_menu_buttons()
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Menu") and visible:
		accept_event()
		visible = false
		return
	if event.is_action_pressed("BuildMenu"):
		print("build Menu pressed")
		visible = !visible
		return

func populate_menu_buttons() -> void:
	# clear tab1
	for child in %Tab1.get_children():
		%Tab1.remove_child(child)
	for scene in constructs:
		var button = buildingSelectButton.instantiate()
		%Tab1.add_child(button)
		
		# must be set after it's added to the scene to give it a chance to load
		button.set_building(scene)
