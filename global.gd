extends Node

# available resources 
var laStandby:Array[La]
var storedLa: int = 0

# world numbers 
var mines: int = 0
var turrets: int = 0
var buildings: int = 0
var hubs: int = 0

# Progression variables 
var conveyorSpeedMultiplier = 1
var mineSpeedMultiplier = 1

#variable game settings 
var constructConveyorRange = 100.0
var conveyorRange = 150.0
var conveyorSpeed = 100.0
var conveyorNodes: Array[ConveyorNode]
var nodeCount = 0

var isHost = false
var isClient = false
var canSpawnYorgi = true
var yorgiCount = 0
@export var maxYorgi = 100

var charList: Array[CharacterBody2D]

var snapVector: Vector2 = Vector2(40,40) 
var world = Node2D
var unitSize = 40
var snapFrac = 2.0
@export var resource_density:int = 160

func _ready() -> void:
	print("global.gd loaded")
func _set_world(node2d: Node2D):
	world = node2d
func _get_world_mouse_pos() -> Vector2:
	if world != null:
		return world.get_global_mouse_position() 
	else: 
		return Vector2.ZERO
