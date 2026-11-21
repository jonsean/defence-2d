extends Node


var isHost = false
var isClient = false
var canSpawnYorgi = true
var yorgiCount = 0
@export var maxYorgi = 100

var charList: Array[CharacterBody2D]

func _ready() -> void:
	print("global.gd loaded")
