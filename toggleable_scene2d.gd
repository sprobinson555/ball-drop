@tool
extends Node2D

@export var disabled: bool = false:
	set(value):
		disabled = value
		_toggle(value)
		
func _toggle(disabled_in: bool) -> void:
	if(disabled_in):
		process_mode = Node.PROCESS_MODE_DISABLED
		hide()
		visible = false
	else:
		process_mode = Node.PROCESS_MODE_ALWAYS
		show()
		visible = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_toggle_signal_received() -> void:
	disabled = !disabled
