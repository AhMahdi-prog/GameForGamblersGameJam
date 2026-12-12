extends Node2D

var quality : float = 100
var isOnAppliance: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func Animate():
	if(is_in_group("midCookFood")):
		$Sprite2D.play("still")
		isOnAppliance = true
	
	else:
		$Sprite2D.play("rotate")
		isOnAppliance = false
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(quality < 0):
		quality = 0;
		
	Animate()
	pass
