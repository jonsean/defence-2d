extends Node

@export var bullet_scene: PackedScene
var current_target: Node2D
var targeting_range: float:
	set(value):
		targeting_range = value
		set_range(value)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start()

func set_range(r:float):
	$EnemyTargetingArea.targeting_range = r

func shoot() -> void:
	var target: Node2D = $EnemyTargetingArea.get_target()
	current_target = target
	var fromVec:Vector2 = get_parent().global_position
	var toVec:Vector2 = target.global_position
	var direction:Vector2 = (toVec - fromVec).normalized()
	
	var bullet = bullet_scene.instantiate()
	bullet.shot_from = get_parent()
	Events.fire_rigid_body.emit(direction, fromVec, bullet)
	
func _on_timer_timeout() -> void:
	var global_position = get_parent().global_position
	$EnemyTargetingArea.global_position = global_position
	if get_parent().active:
		if $EnemyTargetingArea.has_targets:
			shoot()
