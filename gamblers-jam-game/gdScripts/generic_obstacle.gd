extends Node2D

@export var horizontal: bool = false
@export var speed: float = 500.0
@export var ray_length: float = 35.0

@onready var ray: RayCast2D = $AnimatableBody2D/CollisionShape2D/rayCastUp
var direction: Vector2
var degree : float = 1

func _ready() -> void:
	ray.add_exception($AnimatableBody2D)
	direction = Vector2.from_angle(randf() * TAU)
	ray.target_position = direction * ray_length

func _physics_process(delta: float) -> void:
	ray.target_position = direction * ray_length
	ray.force_raycast_update()
	
	if ray.is_colliding():
		var normal := ray.get_collision_normal()
		if normal == Vector2.ZERO:
			normal = -direction
		direction = normal.rotated(deg_to_rad(randf_range(-75.0, 75.0))).normalized()
		ray.target_position = direction * ray_length
	else:
		position += direction * speed * delta
