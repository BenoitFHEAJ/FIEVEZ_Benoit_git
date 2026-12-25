extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	$".".visible = false
	$ItemsMenu.visible = true

func _on_items_menu_mouse_exited() -> void:
	await get_tree().create_timer(1.0).timeout
	if mouse_entered:
		pass
	else:
		$".".visible = true
		$ItemsMenu.visible = false
