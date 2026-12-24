extends TextureButton

func _ready() -> void:
	$GobelinButton.mouse_entered.connect(_on_dark_knight_hovered)
	$GobelinButton.mouse_exited.connect(_on_dark_knight_unhovered)

func _on_dark_knight_hovered() -> void:
	$GobelinButton.material.set_shader_parameter("outline_enabled", true)

func _on_dark_knight_unhovered() -> void:
	$GobelinButton.material.set_shader_parameter("outline_enabled", false)
