extends Node2D
@onready var Me : CharacterBody2D = $Character
@onready var enemy1 : CharacterBody2D = $Enemy1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if is_instance_valid(enemy1) and is_instance_valid(Me):
		enemy1.getXnY(Me.position)
	elif is_instance_valid(enemy1):
		enemy1.changeHasTarget(false)
