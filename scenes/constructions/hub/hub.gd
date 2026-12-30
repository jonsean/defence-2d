extends "res://scenes/constructions/building.gd"
class_name Hub

# Assign the actual graph node in the inspector, or register it on spawn
@export var transport_node: ConveyorNode 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	transport_node = $ConveyorNode


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func activate() -> void:
	super()
	Global.hubs += 1
	print("hub placed")

func call_all_la() -> void:
	var target := transport_node if is_instance_valid(transport_node) else ($ConveyorNode as ConveyorNode)
	if not is_instance_valid(target):
		push_warning("Hub has no valid ConveyorNode to dispatch La to.")
		return
	for la in Global.laStandby:
		if is_instance_valid(la):
			la.set_destination(target)
	# hub always generates 1 la 
	Global.storedLa += 1
	
	
func clear_stored_la() ->void:
	for la in transport_node.resource_queue:
		if is_instance_valid(la) and not la.is_queued_for_deletion():
			la.queue_free()
			Global.storedLa += 1

func _on_call_resource_timer_timeout() -> void:
	if active:
		call_all_la()
		clear_stored_la()

func _exit_tree() -> void:
	super()
	if placed:
		Global.hubs -= 1
