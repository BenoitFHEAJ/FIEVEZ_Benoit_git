extends TextureButton

func _ready() -> void:
	$BlobButton.mouse_entered.connect(_on_mouse_entered)
	$BlobButton.mouse_exited.connect(_on_mouse_exited)

# Hovered
func _on_mouse_entered() -> void: 
	$BlobButton.material.set_shader_parameter("outline_enabled", true)

# Un-Hovered
func _on_mouse_exited() -> void:
	$BlobButton.material.set_shader_parameter("outline_enabled", false)
