extends Node2D

@export var speed: float = 40.0
@export var seconds: float = 1.0
@export var auto_free: bool = true
@onready var label: Label = $Label
@onready var text:
	set(value):
		text = value
		set_text(value)

var _elapsed: float = 0.0
var _start_alpha: float = 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if label:
		_start_alpha = label.modulate.a

func set_text(value: String) -> void:
	if label:
		label.text = value
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if label == null:
		return

	_elapsed += delta

	# Move upward (in Godot 2D, -Y is up)
	label.position.y -= speed * delta

	# Fade out linearly over `seconds`
	var progress: float = clampf(_elapsed / maxf(seconds, 0.0001), 0.0, 1.0)
	var color := label.modulate
	color.a = lerpf(_start_alpha, 0.0, progress)
	label.modulate = color

	if _elapsed >= seconds:
		set_process(false)
		if auto_free:
			queue_free()
