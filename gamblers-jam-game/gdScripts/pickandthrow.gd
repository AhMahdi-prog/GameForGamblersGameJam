extends Area2D

var food_node
var food_highlight
var frame: bool = false
var target_pos = Vector2(0.0, 0.0)
var xBeforeThrow = 0
var height = -70
var holdingItem = false
var simulatingThrow = false
var rate = 14
var inPlate: bool = false

var plate
const ZOMBIE_PUNCH = preload("res://assets/music/Zombie_punch.wav")


var appliance

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	frame = !frame
	target_pos = global_position + Vector2(0,height)	
	

		
		


	if(simulatingThrow and appliance != null):
		
		if(appliance.is_active == true or appliance.foodOnMe and appliance.foodOnMe.isOnAppliance):
			print("appliance is already full")
			holdingItem = true
			simulatingThrow = false
			#appliance.foodOnMe = null
			
		elif(!appliance.started):
			get_node("AudioStreamPlayer2D").play()
			print("should be thrown onto appliance")
			
			food_node.position = appliance.position + Vector2(0,height/2)
			
			holdingItem = false
			simulatingThrow = false
			appliance.is_active = true
			appliance.foodOnMe = food_node
			if(food_node == null):
				print(":didiskull:")
			forgetFood()
			
		
	if(inPlate && plate != null && Input.is_action_just_pressed("interact") && holdingItem):
		print("place the " + str(food_node))
		plate.fStack.append(food_node)
		get_node("AudioStreamPlayer2D").play()
		holdingItem = false
		simulatingThrow = true
		forgetFood()
	elif Input.is_action_just_pressed("interact") and holdingItem:
		get_node("AudioStreamPlayer2D").play()
		print("throw")
		holdingItem = false
		simulatingThrow = true
		if(!appliance):
			forgetFood()
		
		

	
	if(food_highlight != null):
		

		food_highlight.visible = !food_highlight.visible

		if(holdingItem):
			var weight = clamp(rate* delta, 0.0, 1.0)
			food_node.position = food_node.position.lerp(target_pos, weight)

		if Input.is_action_just_pressed("interact") and !holdingItem:
			
			print("pick me up")
			food_node.get_node("Flashing2").visible = false
			holdingItem = true
			
			if(appliance != null and appliance.is_active):
				appliance.is_active = false
		
	
		
	

	


func _on_area_entered(area: Area2D) -> void:
	print("get touched lol")
	if(food_node != null):
		food_node.get_node("Flashing").visible = false
		food_node.get_node("Flashing2").visible = false
	
	
	if area.get_parent().is_in_group("plate"):
		inPlate = true
		print("plateENTER")
		plate = area.get_parent()
		area.get_parent().get_node("Flashing").visible = true
	
	if area.get_parent().is_in_group("stove_Appliance"):
		var gui = get_tree().current_scene.get_node("Player").get_node("Camera2D").get_node("StoveGUI")
		if(gui != null):
			gui.is_active = true
		
		
		appliance = area.get_parent()
		appliance.get_node("Flashing").visible = true
		print("entered stove")
		

		
	if (area.get_parent().is_in_group("FINALbun") or area.get_parent().is_in_group("rawFood") or area.get_parent().is_in_group("cookedFood")) and !holdingItem:
		print("raw area")
		food_node = area.get_parent()
		
		if(food_node.get_node("Flashing") != null):
			food_highlight = food_node.get_node("Flashing")
		if(food_node.get_node("Flashing2") != null):
			food_node.get_node("Flashing2").visible = true
		
	
		
	if (area.get_parent().is_in_group("uncutFood") or area.get_parent().is_in_group("cutFood")) and !holdingItem:
		print("uncut area")
		food_node = area.get_parent()
		food_highlight = food_node.get_node("Flashing")
		food_node.get_node("Flashing2").visible = true
		
		
	pass # Replace with function body.
func despawnUI():
	if(appliance == null):
		return
	appliance.get_node("Flashing").visible = false
	appliance.get_node("Flashing2").visible = false
func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("plate"):
		inPlate = false
		print("plateEXIT")
		area.get_parent().get_node("Flashing").visible = false
		plate = null
	if area.get_parent().is_in_group("stove_Appliance"):
		var gui = get_tree().current_scene.get_node("Player").get_node("Camera2D").get_node("StoveGUI")
		if(gui != null):
			gui.is_active = false
			
		if(appliance != null):
			
			despawnUI.call_deferred();
			if(appliance.applianceIndex == 1 && appliance.is_active):
				print("HEY YOU")
				appliance.discharge(
					appliance.get_node("Sprite2D"), 
					appliance.originalPos, 
					appliance.sTime, 
					appliance.finalColor,
					false) #stop cutting if out of range
			
		appliance = null
		print("exited stove")
		
		
	if(holdingItem):
		return
	forgetFood()
	pass
	
func despawnFoodUI():
	if(food_node == null):
		print("died eraruyt")
		return
	food_node.get_node("Flashing2").visible = false
	food_node.get_node("Flashing").visible = false
	
	food_node = null
	food_highlight = null
	simulatingThrow = false
	holdingItem = false
func forgetFood():
	print("exited")
	if(food_node == null):
		return
	if(food_highlight == null):
		return
	
	food_highlight.visible = false
	food_node.get_node("Flashing2").visible = false
	food_node.get_node("Flashing").visible = false
	
	despawnFoodUI.call_deferred();
	
