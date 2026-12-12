extends ColorRect
@onready var greenBar: ColorRect = $GreenBar

#sorry ahmad i might have borrowed your healthbar script

var hFP: float = 10.0
var max_width: float = 40.0
var OGhealth: float = 0.0
var delta: float = 0.0
var times: float = 25.0
var agreedHealth: float = 888.0

func _ready() -> void:
	

	position = Vector2(-max_width / 2.0, -40.0).rotated(rotation)

	self.size = Vector2(max_width, hFP)
	greenBar.size = Vector2(0, hFP)

func _process(delta: float) -> void:
	self.delta = delta

func setHealthBar(progress) -> void:
	OGhealth = min(agreedHealth, agreedHealth*progress)
	displayHealthBar()
	
func getHealth() -> int:
	return OGhealth

func displayHealthBar() -> void:
	var current_width: float = max_width * (OGhealth / agreedHealth)
	greenBar.size = Vector2(current_width, hFP)

func checkHealth() -> bool:
	return OGhealth <= 0.0

func setHealth() -> void:
	OGhealth = agreedHealth
	displayHealthBar()
