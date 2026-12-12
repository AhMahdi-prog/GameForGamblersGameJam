extends Node2D

var is_active: bool = false
var onScreenOffset = -138
var weight = 8
var upper: Vector2
var origin: Vector2
var rotMult = 0.00008
var dial;
var cookingLevel: float
var resist: float = 20
var rotLimit: float = 100.0
var maxBound: float = 10.0
var originRot: float = 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	upper = position + Vector2(0,onScreenOffset)
	origin = position
	dial = get_node("Dial")
	dial.rotation_degrees = -rotLimit
	originRot = dial.rotation_degrees
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if(is_active):
		position = lerp(position,upper,weight*delta)
	else:
		position = lerp(position,origin,weight*delta)
		
	rotateInput()
	
	
func evalRot():
	cookingLevel = roundi(rad_to_deg((dial.get_rotation()-deg_to_rad(originRot))/4))*0.2
	if(cookingLevel < 0):
		cookingLevel = 0
	#print("current cooking level: " + str(cookingLevel))

func boundDialRotation():
	if(dial.rotation_degrees < -rotLimit):
		dial.rotation_degrees = lerp(
			dial.rotation_degrees,
			-100.0,
			resist*get_process_delta_time()
		)
	
	elif(dial.rotation_degrees > rotLimit):
		dial.rotation_degrees = lerp(
			dial.rotation_degrees,
			100.0,
			resist*get_process_delta_time()
		)
	
	if(dial.rotation_degrees < -rotLimit-maxBound):
		dial.rotation_degrees = -rotLimit-maxBound
		
	if(dial.rotation_degrees > rotLimit+maxBound):
		dial.rotation_degrees = rotLimit+maxBound
		

func rotateInput():
	boundDialRotation()
	
	if(!is_active):
		return
	if (!Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)):
		return
		
	var velocity: Vector2 = Input.get_last_mouse_velocity()
	var dial = get_node("Dial")
	
	dial.transform.x = dial.transform.x.rotated(rotMult*velocity.x)
	dial.transform.y = dial.transform.y.rotated(rotMult*velocity.x)
	
	evalRot()
	
	
	
		
