extends StaticBody2D

@export var self_scene: PackedScene
@export var floatLable: PackedScene

var ID = "building"
var placed: bool = false
var active: bool = false
var _hovered := false

# when it's in placement mode it should follow the cursore and not be multiplayer synked
var inPlacementMode: bool = false
var onDisplay: bool = true

var unitSize = Global.unitSize
var snapFrac = Global.snapFrac


var valid_placement_location:bool = true
var placement_blocked:bool = false
var misc_placement: bool = true
var can_be_placed:bool:
	get: 
		return valid_placement_location and !placement_blocked and misc_placement


var blocking_bodies: Array[Node2D]

func _ready():
	pass

func _input(event: InputEvent) -> void:
	# being used as an icon, do nothing
	if onDisplay:
		return
	if inPlacementMode:
		if event is InputEventMouseMotion:
			var world_pos: Vector2 = get_global_mouse_position()
			var snapped_pos: Vector2 = world_pos.snapped(Vector2(unitSize/snapFrac, unitSize/snapFrac))
			collision_layer = 24
			collision_mask = 24
			# for snapping later
			# var snapped_pos: Vector2 = world_pos.snapped(Vector2(40, 40))
			global_position = snapped_pos
		if event.is_action_pressed("CancelBuild"):
			cancel_placement_mode()
		if event.is_action_pressed("PlaceBuild"):
			try_place_building()
			
func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if !active or !placed:
		return
	if event is InputEventMouseButton and event.is_action_pressed("Select"):
			select_building()
			get_viewport().set_input_as_handled()
	if event is InputEventMouseButton and event.is_action_pressed("AltSelect"):
			alt_select_building()
			get_viewport().set_input_as_handled()
			
func _unhandled_input(event: InputEvent) -> void:
	if !active or !placed:
		return
	if _hovered and not (event is InputEventMouseButton) and event.is_action_pressed("Select"):
		select_building()
		get_viewport().set_input_as_handled()
	if _hovered and not (event is InputEventMouseButton) and event.is_action_pressed("AltSelect"):
		alt_select_building()
		get_viewport().set_input_as_handled()
		
func select_building() -> void:
	print("building selected placeholder")

func alt_select_building() -> void:
	print("Alt building selected Placeholder")

func activate() -> void: 
	onDisplay = false
	inPlacementMode = false
	placed = true
	active = true
	input_pickable = true
	Global.buildings += 1
	mouse_entered.connect(func() -> void: _hovered = true)
	mouse_exited.connect(func() -> void: _hovered = false)
	print("building placed")
	
func set_placement_mode() -> void:
	inPlacementMode = true
	onDisplay = false
	if has_node("RangeIndicator"):
		$RangeIndicator.show_all_range()
	
func cancel_placement_mode() -> void:
	if has_node("RangeIndicator"):
		$RangeIndicator.hide_all_range()
	queue_free()
	
func try_place_building() -> void: 
	if can_be_placed:
		place_building()
		return
	var flable = floatLable.instantiate()
	add_child(flable)
	if placement_blocked:
		flable.text = "Placement Blocked"
	if !valid_placement_location:
		flable.text = "Invalide Placement Location"
	if !misc_placement:
		flable.text = "Can't be placed for unknown reason"
	
		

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


func _on_build_collision_area_body_entered(body: Node2D) -> void:
	blocking_bodies.append(body)
	placement_blocked = true

func _on_build_collision_area_body_exited(body: Node2D) -> void:
	blocking_bodies.erase(body)
	if blocking_bodies.size() == 0:
		placement_blocked = false
	
func _exit_tree() -> void:
	if placed:
		Global.buildings -= 1
