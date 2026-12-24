extends TextureButton

func _ready() -> void:
	$DarkKnightButton.mouse_entered.connect(_on_dark_knight_hovered)
	$DarkKnightButton.mouse_exited.connect(_on_dark_knight_unhovered)

func _on_dark_knight_hovered() -> void:
	$DarkKnightButton.material.set_shader_parameter("outline_enabled", true)

func _on_dark_knight_unhovered() -> void:
	$DarkKnightButton.material.set_shader_parameter("outline_enabled", false)
