extends Control

# Affichage des noeuds par défaut
# Code commenté car les boutons ne réagissent plus après l'appel de ready
#func _ready():
	#$Background.visible = true
	#$Panel/VBoxMenu.visible = true
	#$Panel/VBoxOptions.visible = false

# PLAY BUTTON
func _on_play_button_pressed() -> void:
	# get_tree().change_scene_to_file("res://game.tscn")
	# Adaptation pour rendu
	get_tree().change_scene_to_file("res://Scenes/fight.tscn")

# OPTION BUTTON
func _on_options_button_pressed() -> void:
	$Panel/VBoxOptions.visible = true
	$Panel/VBoxMenu.visible = false

# Coupe la musique du menu quand éteint
func _on_check_button_toggled(toggled_on: bool) -> void:
	if toggled_on :
		$MusicMenu.playing = false
	else :
		$MusicMenu.playing = true
	
# BACK BUTTON (in Vbox Options)
func _on_back_button_pressed() -> void:
	$Panel/VBoxMenu.visible = true
	$Panel/VBoxOptions.visible = false
	
# QUIT BUTTON
func _on_quit_button_pressed() -> void:
	$Panel/VBoxMenu/QuitButton/ConfirmationDialog.visible = true

# CONFIRMATION FOR QUIT BUTTON
func _on_confirmation_dialog_canceled() -> void:
	$Panel/VBoxMenu/QuitButton/ConfirmationDialog.visible = false
func _on_confirmation_dialog_confirmed() -> void:
	get_tree().quit() 
