@tool
extends AnimatableBody2D

# Start and end point for movement path
@export var start_point: Vector2 = Vector2.ZERO:
	set(value):
		start_point = value
		if is_node_ready():
			$PathIndicator.start_point = value
			$Path2D.start_point = value
			
@export var end_point: Vector2 = Vector2.ZERO:
	set(value):
		end_point = value
		if is_node_ready():
			$PathIndicator.end_point = value
			$Path2D.end_point = value

var is_dragging := false
var drag_offset := Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PathIndicator.start_point = start_point
	$PathIndicator.end_point = end_point
	$Path2D.start_point = start_point
	$Path2D.end_point = end_point
	# Make it clickable
	input_pickable = true
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_dragging:
		var parent_centered_mouse_position = get_global_mouse_position() - position
		var closest_path_point = $Path2D.curve.get_closest_point(parent_centered_mouse_position)
		#print("rel_mouse_pos = " , parent_centered_mouse_position, ", closest path point = ", closest_path_point, ", drag offset = ", drag_offset)
		var new_position = closest_path_point + drag_offset
		$Sprite2D.position = new_position
		$CollisionShape2D.position = new_position
		print("new position = ", $CollisionShape2D.position)

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_dragging = true;
			var parent_centered_mouse_position = get_global_mouse_position() - position
			var closest_path_point = $Path2D.curve.get_closest_point(parent_centered_mouse_position)
			print("closest path point = ", closest_path_point)
			var draggable_position = $CollisionShape2D.position
			drag_offset = draggable_position - closest_path_point
			print("drag offset = ", drag_offset)
		else:
			is_dragging = false;

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		is_dragging = false
