extends CharacterBody2D

var speedLimit : float = 0.0
var speed : float = 0.0
var health : int = 100
var speedIncrement := 20.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	motion_mode = MOTION_MODE_FLOATING
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("goLeft", "goRight", "goUp", "goDown")
	
	
	speedLimit = 200.0
	if Input.is_action_pressed("shift"):
		speedLimit = 400.0
	
	if direction == Vector2.ZERO:
		speedLimit = 0.0
	if speedLimit > speed:
		speed += speedIncrement
	if speedLimit < speed:
		speed -= speedIncrement
	
	
	
	velocity = direction * speed
	
	move_and_slide()
# Work for Ahmad -> make a UI/leveling System, healthBar
