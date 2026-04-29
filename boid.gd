extends Node3D

var velocity: Vector3 = Vector3.ZERO
var previous_velocity: Vector3 = Vector3.ZERO
@onready var mesh_control: Node3D = $MeshControl

func _process(_delta: float) -> void:
	mesh_control.look_at(global_position + velocity.normalized())

func _physics_process(delta: float) -> void:
	velocity = lerp(previous_velocity, velocity, delta * 20)
	previous_velocity = velocity
	position += velocity * delta
