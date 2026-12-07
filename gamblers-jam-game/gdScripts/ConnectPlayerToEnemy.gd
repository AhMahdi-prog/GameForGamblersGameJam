extends Node2D
@onready var Me : CharacterBody2D = $Character
@onready var enemy1 : CharacterBody2D = $Enemy1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	enemy1.getXnY(Me.position)
