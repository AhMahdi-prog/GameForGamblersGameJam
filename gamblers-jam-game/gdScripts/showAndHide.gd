extends Sprite2D

var parent
var fade_speed: float = 3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	parent = get_parent()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(parent.is_active == true):
		self_modulate.a = lerp(self_modulate.a, 0.3, fade_speed * delta)
	else:
		self_modulate.a = lerp(self_modulate.a, 0.0, fade_speed * delta)
