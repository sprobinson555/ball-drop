extends AnimatableBody2D

var is_dragging := false
var rotation_offset := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	input_pickable = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_dragging:
		var parent_centered_mouse_position = get_global_mouse_position() - position
		var closest_path_point = $Path2D.curve.get_closest_point(parent_centered_mouse_position)
		var new_rotation = closest_path_point.angle() - rotation_offset
		# rotation_offset = rotation_offset * 0.9
		$Sprite2D.rotation = new_rotation
		$CollisionShape2D.rotation = new_rotation + PI/2
		

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_dragging = true;
			var parent_centered_mouse_position = get_global_mouse_position() - position
			var closest_path_point = $Path2D.curve.get_closest_point(parent_centered_mouse_position)
			var mouse_rotation = closest_path_point.angle()
			rotation_offset = mouse_rotation - $Sprite2D.rotation


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		is_dragging = false
