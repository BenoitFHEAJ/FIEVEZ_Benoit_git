extends TextureButton

func _ready() -> void:
	$GhostButton.mouse_entered.connect(_on_dark_knight_hovered)
	$GhostButton.mouse_exited.connect(_on_dark_knight_unhovered)

func _on_dark_knight_hovered() -> void:
	$GhostButton.material.set_shader_parameter("outline_enabled", true)

func _on_dark_knight_unhovered() -> void:
	$GhostButton.material.set_shader_parameter("outline_enabled", false)
