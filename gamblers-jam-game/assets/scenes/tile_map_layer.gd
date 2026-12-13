extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for x in range(-100, 100):
		for y in range(-100, 100):
			var pos := Vector2i(x, y)
			if get_cell_source_id(pos) == -1:
				set_cell(pos, 0, Vector2i(1, 1))

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
