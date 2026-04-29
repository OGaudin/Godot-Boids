extends Node3D

@export var boid_prefab: PackedScene
@export var boid_count: float = 10
@export var avoid_factor: float = 1
@export var protected_range: float = 3.0
@export var matching_factor: float = 1.0
@export var visible_range: float = 5.0
@export var centering_factor: float = 1.0
@export var max_speed: float = 5
@export var min_speed: float = 2
@export var turn_factor: float = 0.2
@export var roaming_radius: float = 25
@export var obstacles: Node3D
var center: Vector3

func _physics_process(_delta: float) -> void:
	center = Vector3.ZERO
	for boid in get_children():

		var neighboring_boids = 0
		var close: Vector3 = Vector3.ZERO
		var vel_avg = Vector3.ZERO
		var pos_avg = Vector3.ZERO

		for other_boid in get_children():
			if other_boid == boid:
				continue
			elif boid.position.distance_to(other_boid.position) < protected_range:
				close += boid.position - other_boid.position
			elif boid.position.distance_to(other_boid.position) < visible_range:
				neighboring_boids += 1 
				vel_avg += other_boid.velocity
				pos_avg += other_boid.position

		if neighboring_boids > 0:
			vel_avg = vel_avg / neighboring_boids
			pos_avg = pos_avg / neighboring_boids

		boid.velocity += close * avoid_factor
		boid.velocity += (vel_avg - boid.velocity) * matching_factor
		boid.velocity += (pos_avg - boid.position) * centering_factor

		# Roaming soft limit
		boid.velocity += -boid.position.normalized() * turn_factor * pow((boid.position.length())/(roaming_radius),5)
		
		# Avoid obstacles
		for obst in obstacles.get_children():
			var obst_distance = boid.position.distance_to(obst.position)
			if obst_distance > 10:
				continue
			var obstacle_opposite_direction = (boid.position - obst.position).normalized()
			var closeness_factor = pow(obst_distance/10, 5)
			boid.velocity += obstacle_opposite_direction * turn_factor * closeness_factor
		
		# Clamp speed
		var speed = sqrt(boid.velocity.x*boid.velocity.x + boid.velocity.y*boid.velocity.y + boid.velocity.z*boid.velocity.z)
		if speed > max_speed:
			boid.velocity = boid.velocity / speed * max_speed
		elif speed < min_speed:
			boid.velocity = boid.velocity / speed * min_speed
		center += boid.position
	center = center / get_child_count()
