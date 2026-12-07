extends Area2D

var food_node
var food_highlight
var frame: bool = false
var target_pos = Vector2(0.0, 0.0)
var xBeforeThrow = 0
var height = -25
var holdingItem = false
var simulatingThrow = false
var rate = 14

var appliance
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	frame = !frame
	target_pos = global_position + Vector2(0,height)	
	

	if(simulatingThrow and appliance != null):
		if(appliance.is_active == true):
			print("appliance is already full")
		else:
			print("should be thrown onto appliance")
			food_node.position = appliance.position + Vector2(0,height)
			food_node.scale = Vector2(0.8, 0.8)
			holdingItem = false
			simulatingThrow = false
			appliance.is_active = true
			appliance.foodOnMe = food_node
			forgetFood()
			
		
	
	if Input.is_action_just_pressed("interact") and holdingItem:
		print("throw")
		holdingItem = false
		simulatingThrow = true
		if(!appliance):
			forgetFood()
		
		

	
	if(food_highlight != null):
		
		if(frame):
			food_highlight.visible = !food_highlight.visible

		if(holdingItem):
			var weight = clamp(rate* delta, 0.0, 1.0)
			food_node.position = food_node.position.lerp(target_pos, weight)

		if Input.is_action_just_pressed("interact") and !holdingItem:
			
			print("pick me up")
			food_node.get_node("Flashing2").visible = false
			holdingItem = true
		
	
		
	

	


func _on_area_entered(area: Area2D) -> void:
	print("get touched lol")
	if area.get_parent().is_in_group("cuttingBoard_Appliance"):

		appliance = area.get_parent()
		appliance.get_node("Flashing").visible = true
		print("entered stove")
		
	if area.get_parent().is_in_group("rawFood") and !holdingItem:
		print("cucumber area")
		food_node = area.get_parent()
		food_highlight = food_node.get_node("Flashing")
		food_node.get_node("Flashing2").visible = true
		# Example: Change its color to prove you have the reference
		
	pass # Replace with function body.

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("cuttingBoard_Appliance"):
		
		if(appliance != null):
			appliance.get_node("Flashing").visible = false
		appliance = null
		print("exited stove")
	if(holdingItem):
		return
	forgetFood()
	pass
	
func forgetFood():
	print("exited")
	if(food_node == null):
		return
	if(food_highlight == null):
		return
	food_node.get_node("Flashing2").visible = false
	food_highlight.visible = false
	food_node = null
	food_highlight = null
	simulatingThrow = false
	holdingItem = false
