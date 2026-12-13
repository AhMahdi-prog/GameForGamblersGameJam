extends CharacterBody2D

@onready var timer: Timer = %T12324
@onready var redBar: ColorRect = $CollisionShape2D/Sprite2D/healthBar/RedBar
@onready var actualEnemy: AnimatedSprite2D = $CollisionShape2D/AnimatedSprite2D

# Each enemy gets its own independent copy of the logic and variables
var logic := AhmadEnemyLogicIG.new()

func _ready() -> void:
	if is_instance_valid(timer):
		if not timer.timeout.is_connected(_on_timer_timeout):
			timer.timeout.connect(_on_timer_timeout)
		timer.one_shot = false
		timer.start()
	logic.moveLogic(redBar, self)

func _physics_process(delta: float) -> void:
	logic.moveLogic(redBar, self)

func _on_timer_timeout() -> void:
	logic.enemyCurrentStrength = min(logic.enemyCurrentStrength + 15.0, logic.enemyMaxSpeedStrength)

func getXnY(playerPos: Vector2) -> void:
	
	logic.playerPos = playerPos

func changeHasTarget(has_target: bool) -> void:
	logic.has_target = has_target
	#For later but what if I make a group that if 
	#I collife with and I just pressed mouse than 
	#They acept damage because I just "punched" them
	#I can punch enemies so like I can just use the pre
	#existing zombie group I think
	pass
func takeDamage():
	print("TOOK DAMFGE")
	redBar.decreaseHealthBar()
