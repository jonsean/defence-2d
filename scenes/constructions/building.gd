extends StaticBody2D

@export var self_scene: PackedScene
var ID = "building"
var placed: bool = false
var active: bool = false

# when it's in placement mode it should follow the cursore and not be multiplayer synked
var inPlacementMode: bool = false
var onDisplay: bool = true
var preplacement_location: Vector2


func _ready():
	pass

func _input(event: InputEvent) -> void:
	# being used as an icon, do nothing
	if onDisplay:
		return
	if inPlacementMode:
		if event is InputEventMouseMotion:
			var world_pos: Vector2 = get_global_mouse_position()
			
			# for snapping later
			var snapped_pos: Vector2 = world_pos.snapped(Vector2(20, 20))
			global_position = snapped_pos
		if event.is_action_pressed("CancelBuild"):
			cancel_placement_mode()
		if event.is_action_pressed("PlaceBuild"):
			place_building()
			
func activate() -> void: 
	onDisplay = false
	inPlacementMode = false
	placed = true
	active = true
func set_placement_mode() -> void:
	preplacement_location = position
	inPlacementMode = true
	
func cancel_placement_mode() -> void:
	position = preplacement_location
	inPlacementMode = false
	onDisplay = true
	
func place_building() -> void:
	var scene = get_building_scene()
	Events.construct_placed.emit(scene)
	if Input.is_action_pressed("Shift"):
		return
	cancel_placement_mode()
	
func get_building_scene() -> PackedScene:
	# If explicitly assigned in the Inspector, use that override
	if self_scene != null:
		return self_scene
	
	# Otherwise, automatically load the derived scene file this instance came from
	if scene_file_path != "":
		return load(scene_file_path) as PackedScene
	
	return null
