extends Node2D

var quality : float = 100
var maxQuality : float = 100
var isOnAppliance: bool = false
var originalColor
var bar
var gBar
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bar = get_node("HealthBar")
	gBar = bar.get_node("GreenBar")
	originalColor = $Sprite2D.modulate
	bar.setHealthBar(1)
	gBar.color  = Color.ROYAL_BLUE
	
	pass # Replace with function body.

func Animate():
	#print(get_groups())
	if(is_in_group("cutFood")):
		$Sprite2D.play("still")
		
		
		isOnAppliance = true
		
	elif(is_in_group("rawFood")):
		#print("reset")
		$Sprite2D.modulate = originalColor
		$Sprite2D.play("rotate")

	else:
		$Sprite2D.play("rotate")
		isOnAppliance = false
		
	bar.setHealthBar(quality/maxQuality)
	gBar.color = lerp(Color.ORANGE_RED/2,Color.ROYAL_BLUE/2,quality/maxQuality)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(quality < 0):
		quality = 0;
		
	Animate()
	pass
