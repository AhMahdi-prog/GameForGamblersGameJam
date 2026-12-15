extends Node2D
var fStack: Array[Node] = []
var heightM: int = -45






#IRRELEVANT




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func checkBurger():
	var hasMeat = false
	var hasLettuce = false
	
	if(fStack.size() < 4):
		print("too small")
		return
		
	if(!fStack[0].is_in_group("FINALbun")):
		print("DEAD")
		return
	if(!(fStack[1].is_in_group("cookedFood"))):
		if(fStack[1].is_in_group("meat")):
			print("HASMEAT")
			hasMeat = true
		elif(fStack[1].is_in_group("bread")):
			print("HASBREAD")
			hasLettuce = true
		
		
	print("success?")
	return
func _process(delta: float) -> void:
	

	var count = 0
	for node in fStack:
		node.position = position + Vector2(0,count*heightM+-40)
		count += 1
		
	checkBurger()
	pass
