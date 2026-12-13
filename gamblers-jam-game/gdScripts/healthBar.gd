extends ColorRect
@onready var greenBar: ColorRect = $GreenBar

var hFP: float = 10.0
var max_width: float = 40.0
var OGhealth: float = 888.0
var delta: float = 0.0
var times: float = 25.0
var agreedHealth: float = 888.0

func _ready() -> void:
	self.size = Vector2(max_width, hFP)
	greenBar.size = Vector2(max_width, hFP)

func _process(delta: float) -> void:
	self.delta = delta

func decreaseHealthBar() -> void:
	OGhealth = max(0.0, OGhealth + 100.0 * delta * times)
	displayHealthBar()

func displayHealthBar() -> void:
	var current_width: float = max_width * (OGhealth / agreedHealth)
	greenBar.size = Vector2(current_width, hFP)

	
	
func setHealthBar(progress) -> void:
	OGhealth = min(agreedHealth, agreedHealth*progress)
	displayHealthBar()
func checkHealth() -> bool:
	return OGhealth <= 0.0

func setHealth() -> void:
	OGhealth = agreedHealth
	displayHealthBar()
