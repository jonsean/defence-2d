extends PanelContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func update_numbers() -> void:
	%LaLabel.text = str(Global.storedLa)

func _on_update_timer_timeout() -> void:
	update_numbers()
