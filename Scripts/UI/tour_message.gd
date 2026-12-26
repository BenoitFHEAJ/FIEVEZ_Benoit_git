extends Label

# Ferme le message après 3 secondes
func _on_draw() -> void:
	await get_tree().create_timer(3.0).timeout
	$".".visible = false
