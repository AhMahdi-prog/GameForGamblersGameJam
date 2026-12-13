extends Node2D
var is_active: bool = false
var started: bool = false
var foodOnMe
@export var timer = 12
var mag  = 4
var dingTime = 0.2
var yOff = 58
const FINISH_COOKING = preload("uid://5pndyqn1t7du")
@export var STOVE_SFX_1 = preload("uid://bns6j4jv6v70f")
@export var STOVE_SFX_2 = preload("uid://bns6j4jv6v70f")
const INCORRECT_THING = preload("uid://cxwv48kqcstti")
var gui
var strength = 0.35
var originalPos: Vector2
var sTime: int = 0
var finalColor
var pDamp = 9
var canv
var cam
@export var applianceIndex: int = 1; #0 is stove, 1 is cutting board, we probably will add more


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	originalPos = position
	gui = get_tree().current_scene.get_node("Player").get_node("Camera2D").get_node("StoveGUI")
	cam = get_tree().current_scene.get_node("Player").get_node("Camera2D")
	canv = get_tree().current_scene.get_node("Player").get_node("Camera2D").get_node("CanvasModulate")



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(is_active and !started):
		if Input.is_action_just_pressed("applianceInteract"):
			get_node("HealthBar").setHealthBar(0)
			started = true
			print("work!")
			
			var requirement = false
			if(applianceIndex == 0):
				requirement = foodOnMe.is_in_group("rawFood");
			elif(applianceIndex == 1):
				requirement = foodOnMe.is_in_group("uncutFood");
			
			if(foodOnMe != null and requirement):
				startProcess()
			else:
				
					
				print("already cooked")
				
				$AudioStreamPlayer2D.stream = INCORRECT_THING
				$AudioStreamPlayer2D.play()
				
				foodOnMe.scale = Vector2(1.0, 1.0)
				started = false
				is_active = false
				
				sTime  = Time.get_ticks_msec() / 1000.0
				while(Time.get_ticks_msec() / 1000.0 - sTime < 2 && is_active):
					await get_tree().process_frame
					foodOnMe.position = lerp(foodOnMe.position, position - Vector2(0,yOff), 0.1);
	

				
						

	pass
	
func changeType(): #incrememnts processing by 1? idk this is questionable
	if(applianceIndex == 0):
		stoveChange()
	elif(applianceIndex == 1):
		boardChange()
	print(foodOnMe.get_groups())

func stoveChange():
	if(foodOnMe.is_in_group("rawFood")):
		foodOnMe.remove_from_group("rawFood")
		foodOnMe.add_to_group("midCookFood")
	elif(foodOnMe.is_in_group("midCookFood")):
		foodOnMe.remove_from_group("midCookFood")
		foodOnMe.add_to_group("cookedFood")
		
	print(foodOnMe.get_groups())
		
func boardChange():
	if(foodOnMe.is_in_group("uncutFood")):
		foodOnMe.remove_from_group("uncutFood")
		foodOnMe.add_to_group("midCutFood")
	elif(foodOnMe.is_in_group("midCutFood")):
		foodOnMe.remove_from_group("midCutFood")
		foodOnMe.add_to_group("cutFood")
		
	print(foodOnMe.get_groups())
		
func resetCookStatus():
	print("UPON RESETTING! " + str(foodOnMe.get_groups()))
	if(applianceIndex == 0):
		foodOnMe.remove_from_group("midCookFood")
		foodOnMe.add_to_group("rawFood")
	if(applianceIndex == 1):
		foodOnMe.remove_from_group("midCutFood")
		foodOnMe.add_to_group("uncutFood")
		
	print(foodOnMe.get_groups())
	
	if(is_active == true):
		is_active = false
				
		
func startProcess():
	changeType()
	var sTime = Time.get_ticks_msec() / 1000.0
	var renderer = foodOnMe.get_node("Sprite2D")
	var originalColor = renderer.modulate
	

	if(applianceIndex == 0):
		finalColor = Color(0.488, 0.251, 0.0, 1.0)
	elif(applianceIndex == 1):
		finalColor = Color(0.518, 0.469, 0.806, 1.0)
	else:
		finalColor = Color(0.0, 0.0, 0.0, 1.0)
	
	
	originalPos  = foodOnMe.position
	$AudioStreamPlayer2D.stream = STOVE_SFX_1
	$AudioStreamPlayer2D.play()
	var timeSave = 0
	var bar = get_node("HealthBar")
	var gBar = bar.get_node("GreenBar")
	$AudioStreamPlayer2D2.stream = STOVE_SFX_2
	$AudioStreamPlayer2D2.play()
	
	canv = get_tree().current_scene.get_node("Player").get_node("Camera2D").get_node("CanvasModulate")
	cam = canv.get_parent()
	sTime = Time.get_ticks_msec() / 1000.0
	while(Time.get_ticks_msec() / 1000.0 - sTime + timeSave < timer 
		&& is_active):
		
		if(foodOnMe == null):
			await get_tree().process_frame
			resetCookStatus()
			is_active = false
			return
			
		
		var fractionDone = (Time.get_ticks_msec() / 1000.0 - sTime + timeSave)/timer
		
		bar.setHealthBar(fractionDone)
		gBar.color = lerp(Color.GREEN,Color.ORANGE_RED,fractionDone)

		

		$AudioStreamPlayer2D2.volume_linear = min((gui.cookingLevel/10),0.6)
		
		timeSave += (gui.cookingLevel/pDamp)/timer
		
		renderer.modulate = lerp(originalColor,finalColor,fractionDone)
		foodOnMe.position = originalPos + Vector2(randf()*mag,randf()*mag)
		foodOnMe.quality -= (gui.cookingLevel)/timer*strength;
		$AudioStreamPlayer2D.pitch_scale = 1 + (gui.cookingLevel/pDamp)
		
		
		canv.color = Color(1, 1-(gui.cookingLevel-1)/10, 1-gui.cookingLevel/10,1.0)
		cam.offset = Vector2(randf()*gui.cookingLevel,randf()*gui.cookingLevel)
		
		
		#print(str(Time.get_ticks_msec() / 1000.0 - sTime) + "/" + str(timer) + "seconds elapsed")
		print("NEW FOOD QUALITY: " + str(foodOnMe.quality) + 
			" TIME: " + str(Time.get_ticks_msec() / 1000.0 - sTime)
			+" TIME SAVED: " + str(timeSave))
		await get_tree().process_frame
		
		
		

	
	if(!is_active):
		return
	
	discharge(renderer, originalPos, sTime, finalColor, true)
	
	
	
func discharge(rendererReal, originalPos, sTime, finalColor, success):
	$AudioStreamPlayer2D2.stop()
	$AudioStreamPlayer2D.pitch_scale = 1
	canv.color = Color(1, 1, 1,1.0)
	cam.offset = Vector2(0,0)
	is_active = false
	print(success)
	if(success):
		print("Succeeded")
		sTime = Time.get_ticks_msec() / 1000.0
		
		changeType()
		rendererReal.modulate = finalColor#done
		$AudioStreamPlayer2D.stream = FINISH_COOKING
		$AudioStreamPlayer2D.play()
		while(Time.get_ticks_msec() / 1000.0 - sTime < 0.2):
			await get_tree().process_frame

			foodOnMe.position = lerp(foodOnMe.position, position - Vector2(0,yOff), 0.1);
			
			
		get_node("HealthBar").setHealthBar(0)
		
		
	else:
		get_node("HealthBar").setHealthBar(0)
		foodOnMe.quality = foodOnMe.maxQuality;
		print("Failed")
		resetCookStatus()
		var fasterCook = 0
		$AudioStreamPlayer2D.stream = INCORRECT_THING
		
		$AudioStreamPlayer2D.play()
		
		sTime = Time.get_ticks_msec() / 1000.0
		while(Time.get_ticks_msec() / 1000.0 - sTime < 0.2):
			await get_tree().process_frame
			if(foodOnMe == null):
				continue
			foodOnMe.position = lerp(foodOnMe.position, position - Vector2(0,yOff), 0.1);
		

		

		


	
	

	
		
		

	
		
		

	foodOnMe = null
	started = false
	

	
	
	
	
	
