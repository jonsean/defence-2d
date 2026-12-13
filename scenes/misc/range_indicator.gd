extends Node2D
class_name RangeIndicator

@export var radius: float = 120.0:
	set(value):
		radius = maxf(0.0, value)
		queue_redraw()

@export var fill_color: Color = Color(0.2, 0.75, 1.0, 0.14):
	set(value):
		fill_color = value
		queue_redraw()

@export var border_color: Color = Color(0.2, 0.75, 1.0, 0.85):
	set(value):
		border_color = value
		queue_redraw()

@export var border_width: float = 2.5:
	set(value):
		border_width = maxf(0.5, value)
		queue_redraw()

@export var segments: int = 72:
	set(value):
		segments = maxi(12, value)
		queue_redraw()

func _ready() -> void:
	# Keep indicators from blocking clicks or physics, and draw behind top details
	z_index = -1
	add_to_group("range_indicators")
	hide_range()

func _draw() -> void:
	if not visible or radius <= 0.0:
		return

	draw_circle(Vector2.ZERO, radius, fill_color)
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, segments, border_color, border_width, true)


func show_range(new_radius: float = -1.0) -> void:
	var parrent = get_parent()
	if parrent.inPlacementMode or parrent.active:
		if new_radius >= 0.0:
			radius = new_radius
		visible = true
		queue_redraw()

func hide_range() -> void:
	visible = false

func show_all_range() -> void:
	get_tree().call_group("range_indicators", "show_range")
	
func hide_all_range() -> void: 
	get_tree().call_group("range_indicators", "hide_range")


func _on_tree_entered() -> void:
	if "radius" in get_parent():
		radius = get_parent().radius
