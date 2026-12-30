extends Node

var unitSize = Global.unitSize
var snapFrac = Global.snapFrac
func _ready() -> void:
	Events.construct_placed.connect(_on_construct_placed)


func _on_construct_placed(constructScene: PackedScene) -> void:
	if constructScene == null or constructScene.resource_path.is_empty():
		return

	# Grab the clicking peer's world mouse position locally before sending the RPC
	var world_pos: Vector2 = get_parent().get_global_mouse_position()
	var snapped_pos: Vector2 = world_pos.snapped(Vector2(unitSize/snapFrac, unitSize/snapFrac))
	if multiplayer.is_server():
		_spawn_construct(constructScene.resource_path, snapped_pos)
	else:
		_request_place_construct.rpc_id(1, constructScene.resource_path, world_pos)


@rpc("any_peer", "call_local", "reliable")
func _request_place_construct(scene_path: String, world_pos: Vector2) -> void:
	if not multiplayer.is_server():
		return
	_spawn_construct(scene_path, world_pos)


func _spawn_construct(scene_path: String, world_pos: Vector2) -> void:
	var scene := load(scene_path) as PackedScene
	if scene == null:
		return

	var instance := scene.instantiate()
	# Note: `add_child(instance, true)` uses readable unique names; `MultiplayerSpawner`
	# will replicate this node if `scene_path` is in its spawnable scenes list.
	add_child(instance, true)
	instance.activate()

	
	if instance is Node2D:
		instance.global_position = world_pos
