class_name AhmadEnemyLogicIG
extends RefCounted

var enemyMaxSpeedStrength: float = 400.0
var enemyCurrentStrength: float = 0.0
var playerPos: Vector2 = Vector2.ZERO
var has_target: bool = true

func moveLogic(redBar: ColorRect, enemy: CharacterBody2D) -> void:
	print("Target: ", has_target, " | Speed: ", enemyCurrentStrength, " | Dist: ", enemy.global_position.distance_to(playerPos))

	if is_instance_valid(redBar) and redBar.checkHealth():
		enemy.queue_free()
		return

	if not has_target or enemy.global_position.distance_to(playerPos) < 10.0:
		enemy.velocity = Vector2.ZERO
		enemy.move_and_slide()
		return

	var direction: Vector2 = (playerPos - enemy.global_position).normalized()
	enemy.velocity = direction * enemyCurrentStrength

	if enemy.velocity.x < 0:
		enemy.actualEnemy.flip_h = false
	elif enemy.velocity.x > 0:
		enemy.actualEnemy.flip_h = true

	enemy.move_and_slide()
