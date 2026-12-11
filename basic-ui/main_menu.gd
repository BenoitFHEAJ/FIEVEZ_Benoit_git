extends Control

#func _init() -> void:
	#$Panel/VBoxMenu.visible = true
	#$Panel/VBoxOptions.visible = false

# PLAY BUTTON
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")

# OPTION BUTTON
func _on_options_button_pressed() -> void:
	$Panel/VBoxOptions.visible = true
	$Panel/VBoxMenu.visible = false

# QUIT BUTTON
func _on_quit_button_pressed() -> void:
	get_tree().quit()

# BACK BUTTON (in Vbox Options)
func _on_back_button_pressed() -> void:
	$Panel/VBoxMenu.visible = true
	$Panel/VBoxOptions.visible = false
	
