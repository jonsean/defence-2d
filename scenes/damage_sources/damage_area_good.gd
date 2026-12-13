extends Area2D

signal hit(damageDealt: float)
@export var dmg = 8
var damage_source : Node2D
var shot_from : Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage_source = get_parent()
	if "shot_from" in damage_source:
		shot_from = damage_source.shot_from

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	print(area, "entered")


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(dmg, damage_source.global_position, shot_from)
		hit.emit(dmg)
