extends Node2D

var is_active: bool = false
var onScreenOffset = -105
var weight = 8
var upper: Vector2
var origin: Vector2
var rotMult = 0.0001
var dial;
var cookingLevel: float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	upper = position + Vector2(0,onScreenOffset)
	origin = position
	dial = get_node("Dial")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if(is_active):
		position = lerp(position,upper,weight*delta)
	else:
		position = lerp(position,origin,weight*delta)
		
	rotateInput()
	
	
func evalRot():
	cookingLevel = roundi(rad_to_deg(dial.get_rotation()/4))*0.2
	if(dial.rotation_degrees < 0.0):
		dial.rotation_degrees = 0.0
	#print("current cooking level: " + str(cookingLevel))

func rotateInput():
	if(!is_active):
		return
	if (!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)):
		return
		
	var velocity: Vector2 = Input.get_last_mouse_velocity()
	var dial = get_node("Dial")
	
	dial.transform.x = dial.transform.x.rotated(rotMult*velocity.x)
	dial.transform.y = dial.transform.y.rotated(rotMult*velocity.x)
	
	evalRot()
	
	
	
		
