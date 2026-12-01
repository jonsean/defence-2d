extends "res://scenes/constructions/building.gd"

var targetPriority = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var target = $Gun.current_target
	if target != null:
		track_target(target)

func track_target(target: Node2D) -> void:
	$Sprite2D.look_at(target.global_position)
