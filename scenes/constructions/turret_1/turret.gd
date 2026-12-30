extends "res://scenes/constructions/building.gd"

var targetPriority = 2
@export var radius:float = 500.0:
	set(value):
		radius = maxf(0.0, value)
		if is_node_ready():
			_apply_radius_to_gun()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_apply_radius_to_gun()
	$RangeIndicator.radius = radius
	$RangeIndicator.fill_color = Color(1.0, 0.537, 0.559, 0.14)
	$RangeIndicator.border_color = Color(1.0, 0.542, 0.526, 0.85)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if !active:
		return
	var target = $Gun.current_target
	if target != null:
		track_target(target)

func activate() -> void:
	super()
	Global.turrets += 1
	print("turret placed")
	
func track_target(target: Node2D) -> void:
	$Sprite2D.look_at(target.global_position)

func _apply_radius_to_gun() -> void:
	if $Gun:
		$Gun.set_range(radius)

func _exit_tree() -> void:
	super()
	if placed:
		Global.turrets -= 1 
	
	
