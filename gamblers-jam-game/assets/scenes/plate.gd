extends Node2D
var fStack: Array[Node] = []
var heightM: int = -45

@export var hiddenBurger: Node2D





#IRRELEVANT




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hiddenBurger.hide()
	hiddenBurger.process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func checkBurger():
	var hasMeat = false
	var hasLettuce = false
	
	if(fStack.size() < 4):
		print("too small")
		return
		
	if(!fStack[0].is_in_group("FINALbun")):
		#print("DEAD")
		return
	if((fStack[1].is_in_group("cookedFood"))):
		hasMeat = true
	if((fStack[1].is_in_group("cutFood"))):
		hasLettuce = true
	if((fStack[2].is_in_group("cookedFood"))):
		hasMeat = true
	if((fStack[2].is_in_group("cutFood"))):
		hasLettuce = true
	if(!fStack[3].is_in_group("FINALbun")):
		#print("DEAD")
		return
		
	if(!(hasMeat and hasLettuce)):
		print("middle is wrong")
		return
		
	print("BURGER!!!")
	for node in fStack:
		node.queue_free()
		
	fStack = fStack.filter(func(node): return is_instance_valid(node))
	hiddenBurger.show()
	hiddenBurger.process_mode = Node.PROCESS_MODE_INHERIT
	return
func _process(delta: float) -> void:
	
	fStack = fStack.filter(func(node): return is_instance_valid(node))
	var count = 0
	for node in fStack:
		node.position = position + Vector2(0,count*heightM+-40)
		count += 1
		
	checkBurger()
	pass
