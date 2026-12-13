extends Node2D

@onready var Me: CharacterBody2D = get_tree().get_first_node_in_group("player")


func _process(_delta: float) -> void:
	var has_player := is_instance_valid(Me)
	
	for enemy in get_tree().get_nodes_in_group("zombies"):
		if is_instance_valid(enemy):
			if has_player:
				enemy.getXnY(Me.position)
			else:
				enemy.changeHasTarget(false)
	
	
	if has_player:
		var hit_enemy: Node = Me.hitFromGuy()
		if is_instance_valid(hit_enemy) and hit_enemy.has_method("takeDamage"):
			hit_enemy.takeDamage()
