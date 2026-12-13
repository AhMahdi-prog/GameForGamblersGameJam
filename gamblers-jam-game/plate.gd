extends Node2D
var fStack: Array[Node] = []
var heightM: int = -45






#IRRELEVANT




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func checkBurger():
	pass
func _process(delta: float) -> void:
	

	var count = 0
	for node in fStack:
		node.position = position + Vector2(0,count*heightM+-40)
		count += 1
		
	checkBurger()
	pass
