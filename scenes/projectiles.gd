extends Node

# should be changed later
var bullet_speed = 200
@export var bullet_scene:PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Events.projectile_fired.connect(fire_projectile)
	Events.fire_rigid_body.connect(handle_fire_rigid_body)
	

func handle_fire_rigid_body(direction:Vector2, origin:Vector2, projectile: RigidBody2D) -> void:
	if multiplayer.is_server():
		var speed = bullet_speed
		if "speed_default" in projectile:
			speed = projectile.speed_default
		projectile.linear_velocity = direction * speed
		projectile.global_position = origin
		add_child(projectile, true)

func fire_projectile(direction: Vector2, origin: Vector2):
	if multiplayer.is_server():
		var bullet = bullet_scene.instantiate()
		bullet.linear_velocity = direction * bullet_speed
		var startPos:Vector2 = origin
		bullet.global_position = startPos
		add_child(bullet, true)
