extends Node

@warning_ignore("unused_signal")
signal host_button_signal(port: int)
@warning_ignore("unused_signal")
signal join_button_signal(adress: String)

@warning_ignore("unused_signal")
signal projectile_fired(direction: Vector2, origin: Vector2)
@warning_ignore("unused_signal")
signal fire_rigid_body(direction: Vector2, origin:Vector2, projectile: RigidBody2D)
@warning_ignore("unused_signal")
signal construct_placed(scene: PackedScene)
@warning_ignore("unused_signal")
signal construct_in_placement(scene: PackedScene)


signal added_mined_resource(resource: MinedResource)

func _ready() -> void:
	print("events.gd loaded")
