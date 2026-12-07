extends Node2D
var is_active: bool = false
var started: bool = false
var foodOnMe
var timer = 6


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(is_active and !started):
		if Input.is_action_just_pressed("applianceInteract"):
			started = true
			print("work!")
			startProcess()

	pass
func startProcess():
	var sTime = Time.get_ticks_msec() / 1000.0
	var renderer = foodOnMe.get_node("Sprite2D")
	while(Time.get_ticks_msec() / 1000.0 - sTime < timer):
		await get_tree().process_frame
		renderer.modulate = Color(1, 0.5, 0.5, 1.0)
		
		print(str(Time.get_ticks_msec() / 1000.0 - sTime) + "/" + str(timer) + "seconds elapsed")
	
	renderer.modulate = Color(1, 0, 0, 1.0) #done
	foodOnMe.scale = Vector2(1.0, 1.0)
	started = false
	is_active = false
	
	
