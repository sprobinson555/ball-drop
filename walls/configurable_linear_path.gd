@tool
extends Path2D

@export var start_point = Vector2(0,0):
	set(value):
		start_point = value
		_update_path()
@export var end_point = Vector2(0,0):
	set(value):
		end_point = value
		_update_path()

func _update_path():
	curve.set_point_position(0, start_point)
	curve.set_point_position(1, end_point)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_update_path()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
