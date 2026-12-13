extends Area2D

@export var  targeting_range:float:
	set(value):
		targeting_range = value
		set_targeting_range(value)

var targets: Array[Node2D]
var has_targets = false

signal target_accuired
signal target_lost
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	has_targets = false
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func get_target() -> Node2D:
	if targets.size() > 0:
		return targets[0]
	else:
		return null

func set_targeting_range(targ_range: float) -> void:
	$CollisionShape2D.shape.radius = targ_range

func _on_body_entered(body: Node2D) -> void:
	if "targetable" in body:
		targets.append(body)
		if !has_targets:
			target_accuired.emit()
			has_targets = true


func _on_body_exited(body: Node2D) -> void:
	targets.erase(body)
	if targets.size() < 1:
		has_targets = false
		target_lost.emit()
