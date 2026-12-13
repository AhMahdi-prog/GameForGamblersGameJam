extends CharacterBody2D

var speedLimit : float = 0.0
var speed : float = 0.0
var cSpeed: Vector2 = Vector2(0,0)
var speedIncrement := 20.0
var accel = 12
var reduce = 1

@export var walk_speed: float = 160.0
@export var sprint_speed: float = 300.0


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


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	motion_mode = MOTION_MODE_FLOATING
	
	sprint_timer.wait_time = 5.0
	sprint_timer.one_shot = true
	
	cooldown_timer.wait_time = 5.0
	cooldown_timer.one_shot = true
	

	



func _on_timer_timeout() -> void:
	can_sprint = false
	cooldown_timer.start()


func _on_cooldown_timeout() -> void:
	can_sprint = true
func hitFromGuy():
	return otherStuff.damage(raycast)
	


	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("goLeft", "goRight", "goUp", "goDown")
	
	
	speedLimit = 160.0
	if Input.is_action_pressed("shift"):
		speedLimit = 300.0

	if Input.is_action_pressed("goDown"):
		animated_sprite_2d.play("frontWalk")
	elif Input.is_action_pressed("goUp"):
		animated_sprite_2d.play("backWalk")
	elif Input.is_action_pressed("goRight"):
		animated_sprite_2d.flip_h = false
		animated_sprite_2d.play("sideWalk")
	elif Input.is_action_pressed("goLeft"):
		animated_sprite_2d.flip_h = true
		animated_sprite_2d.play("sideWalk")

	
	
		
	
	if direction == Vector2.ZERO:
		animated_sprite_2d.pause()
		animated_sprite_2d.stop()
		animated_sprite_2d.frame = 0
		animated_sprite_2d.frame_progress = 0.0
		speedLimit = 0.0
	
		
	if(direction.x > 0):
		cSpeed.x = lerp(cSpeed.x,speedLimit*reduce,accel*delta)
	elif(direction.x < 0):
		cSpeed.x = lerp(cSpeed.x,-speedLimit*reduce,accel*delta)
	else:
		cSpeed.x = lerp(cSpeed.x,0.0,accel*delta)
	
	if(direction.y > 0):
		cSpeed.y = lerp(cSpeed.y,speedLimit*reduce,accel*delta)
	elif(direction.y < 0):
		cSpeed.y = lerp(cSpeed.y,-speedLimit*reduce,accel*delta)
	else:
		cSpeed.y = lerp(cSpeed.y,0.0,accel*delta)
	
	if(direction.y != 0 and direction.x != 0):
		reduce = 0.707
	else:
		reduce = 1
	
	velocity = cSpeed
	
	move_and_slide()
#
