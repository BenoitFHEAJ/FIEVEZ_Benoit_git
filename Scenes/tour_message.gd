extends Label

func _on_draw() -> void:
	await get_tree().create_timer(3.0).timeout
	$".".visible = false
