@tool
extends Line2D

@export var start_point = Vector2(0,0):
	set(value):
		start_point = value
		_update_line()
@export var end_point = Vector2(0,0):
	set(value):
		end_point = value
		_update_line()

func _update_line():
	points = PackedVector2Array([start_point, end_point])

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_update_line()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
