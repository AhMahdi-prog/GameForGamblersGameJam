class_name UniversalThings extends Node



func damage(raycast: RayCast2D):
	if Input.is_action_just_pressed("click") and raycast.is_colliding():
		var collider := raycast.get_collider()
		if is_instance_valid(collider) and collider.is_in_group("zombies") :
			return collider
	return null
func takeRaycastAndReassign(direction: Vector2, raycast: RayCast2D):
	pass
