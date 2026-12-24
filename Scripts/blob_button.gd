extends TextureButton

func _ready() -> void:
	$BlobButton.mouse_entered.connect(_on_dark_knight_hovered)
	$BlobButton.mouse_exited.connect(_on_dark_knight_unhovered)

func _on_dark_knight_hovered() -> void:
	$BlobButton.material.set_shader_parameter("outline_enabled", true)

func _on_dark_knight_unhovered() -> void:
	$BlobButton.material.set_shader_parameter("outline_enabled", false)
