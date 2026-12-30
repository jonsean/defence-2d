extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !multiplayer.is_server():
		return
	Events.added_mined_resource.connect(add_mined_resource)

func add_mined_resource(resource: MinedResource) -> void: 
	add_child(resource, true)
	
