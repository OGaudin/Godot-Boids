extends Camera3D

@onready var camera_pivot: Node3D = $".."
var last_mouse_pos: Vector2

func _process(delta: float) -> void:
	look_at(Vector3.ZERO)
	if Input.is_action_pressed("rotate"):
		camera_pivot.rotation.y -= (get_viewport().get_mouse_position().x - last_mouse_pos.x) * delta * 0.5 
	last_mouse_pos = get_viewport().get_mouse_position()
