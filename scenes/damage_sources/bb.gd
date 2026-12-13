extends RigidBody2D

@export var hp = 3
@export var speed_default = 400

var shot_from : Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass




func _on_damage_area_hit(damageDealt: float) -> void:
	hp -= 1
	$DamageAreaGood.dmg -= damageDealt/2
	if hp <= 0: 
		queue_free()
	if damageDealt <= 0:
		queue_free()


func _on_death_timer_timeout() -> void:
	queue_free()
