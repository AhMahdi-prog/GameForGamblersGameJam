extends Node2D

var quality : float = 100
var isOnAppliance: bool = false
var originalColor
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	originalColor = $Sprite2D.modulate
	pass # Replace with function body.

func Animate():
	if(is_in_group("midCutFood")):
		$Sprite2D.play("still")
		isOnAppliance = true
		
	if(is_in_group("uncutFood")):
		print("reset")
		$Sprite2D.modulate = originalColor
	
	else:
		$Sprite2D.play("rotate")
		isOnAppliance = false
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(quality < 0):
		quality = 0;
		
	Animate()
	pass
