extends CharacterBody2D

var speed :float = 200.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	motion_mode = MOTION_MODE_FLOATING
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("goLeft", "goRight", "goUp", "goDown")
	speed = 200.0
	if Input.is_action_just_pressed("shift"):
		speed = 400.0
	
	velocity = direction * speed
	
	move_and_slide()
	
