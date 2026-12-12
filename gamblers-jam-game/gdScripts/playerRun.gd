

extends CharacterBody2D


var speedLimit : float = 0.0
var speed : float = 0.0
var speedIncrement := 20.0
@onready var RedBar: ColorRect = $CollisionShape2D/Sprite2D/healthBar/RedBar
@onready var timer1: Timer = $Timer
@onready var cooldownTimer: Timer = $Cooldown
var cooldown: bool =  true;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	motion_mode = MOTION_MODE_FLOATING
	timer1.wait_time = 5.0
	timer1.one_shot = true
	cooldownTimer.wait_time = 5.0
	cooldownTimer.one_shot = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("goLeft", "goRight", "goUp", "goDown")
	
	
	speedLimit = 200.0
	if Input.is_action_pressed("shift") and cooldown:
		speedLimit = 400.0
	if Input.is_action_just_pressed("shift") and cooldown:
		timer1.start()
		print("timer1 Started")
		
	
	if direction == Vector2.ZERO:
		speedLimit = 0.0
	if speedLimit > speed:
		speed += speedIncrement
	if speedLimit < speed:
		speed -= speedIncrement
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		
		if collider and (collider.is_in_group("obstacles") or collider.is_in_group("zombies")):
				if is_instance_valid(RedBar):
					RedBar.decreaseHealthBar()
				if RedBar.checkHealth():
					position.x = 0
					position.y = 0
					RedBar.setHealth()
	
	
	velocity = direction * speed 
	
	move_and_slide()
# Work for Ahmad -> make a UI/leveling System, healthBar


func _on_timer_timeout() -> void:
	speedLimit = 200;
	cooldown = false
	cooldownTimer.start()
	print("Cooldown started")


func _on_cooldown_timeout() -> void:
	cooldown = !cooldown
