extends Control

func _ready():
	$Overlay.visible = true

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://basic-ui/main_menu.tscn")

# QUIT BUTTON
func _on_quit_button_pressed() -> void:
	$VBoxContainer/QuitButton/ConfirmationDialog.visible = true

# CONFIRMATION FOR QUIT BUTTON
func _on_confirmation_dialog_canceled() -> void:
	$Panel/VBoxMenu/QuitButton/ConfirmationDialog.visible = false
func _on_confirmation_dialog_confirmed() -> void:
	get_tree().quit() 
