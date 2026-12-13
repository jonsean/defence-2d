extends RigidBody2D

@export var speed = 100

var drift_direction: Vector2
var current_target: Vector2
var priority_target_node: Node2D
var current_target_node: Node2D
@export var max_health: float = 100
@export var current_health: float = max_health
var update_counter = 0

var targetable = true

var targets: Array[Node2D]

func _enter_tree() -> void:
	# Enemies are controlled by the server (Peer ID 1)
	set_multiplayer_authority(1)
	
func _ready() ->void: 
	pass
	
		
func take_damage(dmg:int = 1, from:Vector2 = Vector2.INF, shot_from_node: Node2D = null) -> void:
	current_health -= dmg
	if current_health <= 0:
		death()
	if current_target_node == null and from != Vector2.INF:
		drift_direction = from - global_position
	if shot_from_node != null: 
		print(shot_from_node)
		current_target_node = shot_from_node

func death() -> void: 
	Global.yorgiCount -= 1
	queue_free()
	
func _physics_process(_delta: float) -> void:
	# Only the server runs enemy AI and movement logic
	if not is_multiplayer_authority():
		return

	# Server-side movement code here...
	
	# update target posisition
	if current_target_node != null:
			current_target = current_target_node.global_position
	# 1. Get the vector pointing to the target
	var to_target = Vector2.ZERO
	if drift_direction:
		to_target = drift_direction
	if current_target:
		to_target = current_target - global_position
	# 2. Normalize the vector to get a clean direction (length of 1)
	var direction = to_target.normalized()
	# 3. Apply foce
	linear_velocity = direction * speed 

func update_target() -> void:
	update_counter += 1
	if priority_target_node != null:
		current_target_node = priority_target_node
		return
	if update_counter % 4 == 0:
		drift_direction = Vector2.ZERO
	if targets.size() == 0:
		current_target_node = null 
		return
	current_target_node = targets[0]
	
func _on_agro_range_area_2d_body_entered(body: Node2D) -> void:
	if "targetPriority" in body: 
		targets.append(body)

func _on_agro_range_area_2d_body_exited(body: Node2D) -> void:
	targets.erase(body)

func _on_target_timer_timeout() -> void:
	update_target()
