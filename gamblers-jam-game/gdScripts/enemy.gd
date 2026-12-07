extends CharacterBody2D

@onready var timer : Timer = $Timer

var enemyMaxSpeedStrength = 600.0
var enemyMinSpeedStrength = 200.0
var enemyCurrentStrength = 0.0
var playerPos := Vector2.ZERO
func _ready() -> void:
	timer.start(10)
	timer.wait_time = 1.0      
	timer.one_shot = false     
	timer.start()
func getXnY(pP : Vector2):
	playerPos = pP

func _physics_process(delta: float) -> void:
	var direction := (playerPos - position).normalized()
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	
	velocity = direction * enemyCurrentStrength

	move_and_slide()


func _on_timer_timeout() -> void:
	if enemyCurrentStrength < enemyMinSpeedStrength or enemyCurrentStrength < enemyMaxSpeedStrength:
		enemyCurrentStrength += 30;
	if enemyCurrentStrength > enemyMaxSpeedStrength:
		enemyCurrentStrength -+ 30;
