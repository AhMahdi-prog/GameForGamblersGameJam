extends ColorRect
@onready var greenBar : ColorRect = $GreenBar
var hFP : float = 10.0
var width: float = 40.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.size = Vector2(width, hFP)
	greenBar.size = Vector2(width, hFP)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
#Create this pls Sometime Later
func decreaseHealthBar():
	pass
	
