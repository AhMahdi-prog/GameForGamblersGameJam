extends CharacterBody2D

@export var walk_speed: float = 160.0
@export var sprint_speed: float = 300.0
@export var accel: float = 12.0

@onready var raycast: RayCast2D = $RayCast2D
@export var interact_distance: float = 40.0

var speed_limit: float = 0.0
var current_velocity: Vector2 = Vector2.ZERO
var can_sprint: bool = true

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var red_bar: ColorRect = $CollisionShape2D/Sprite2D/healthBar/RedBar
@onready var sprint_timer: Timer = $Timer
@onready var cooldown_timer: Timer = $Cooldown

var otherStuff := UniversalThings.new()

func _ready() -> void:
	motion_mode = MOTION_MODE_FLOATING
	
	sprint_timer.wait_time = 5.0
	sprint_timer.one_shot = true
	
	cooldown_timer.wait_time = 5.0
	cooldown_timer.one_shot = true


func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("goLeft", "goRight", "goUp", "goDown")
	
	
	speed_limit = walk_speed
	if Input.is_action_pressed("shift") and can_sprint and direction != Vector2.ZERO:
		speed_limit = sprint_speed
		if sprint_timer.is_stopped():
			sprint_timer.start()
	
	
	if direction == Vector2.ZERO:
		speed_limit = 0.0
		animated_sprite_2d.stop()
		animated_sprite_2d.frame = 0
	else:
		# Point the RayCast2D in the player's current direction
		raycast.target_position = direction.normalized() * interact_distance
	
		if abs(direction.y) > abs(direction.x):
			if direction.y > 0:
				animated_sprite_2d.play("frontWalk")
			else:
				animated_sprite_2d.play("backWalk")
		else:
			animated_sprite_2d.flip_h = direction.x < 0
			animated_sprite_2d.play("sideWalk")
	
	
	
	var target_velocity: Vector2 = direction * speed_limit
	current_velocity = current_velocity.lerp(target_velocity, accel * delta)
	velocity = current_velocity
	
	move_and_slide()
	
	
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		
		if collider and (collider.is_in_group("obstacles") or collider.is_in_group("zombies")):
			if is_instance_valid(red_bar):
				red_bar.decreaseHealthBar()
				if red_bar.checkHealth():
					global_position = Vector2.ZERO
					red_bar.setHealth()


func _on_timer_timeout() -> void:
	can_sprint = false
	cooldown_timer.start()


func _on_cooldown_timeout() -> void:
	can_sprint = true
func hitFromGuy():
	return otherStuff.damage(raycast)
