extends TextureButton

func _ready() -> void:
	$DarkKnightButton.mouse_entered.connect(_on_mouse_entered)
	$DarkKnightButton.mouse_exited.connect(_on_mouse_exited)

# Hovered
func _on_mouse_entered() -> void: 
	$DarkKnightButton.material.set_shader_parameter("outline_enabled", true)

# Un-Hovered
func _on_mouse_exited() -> void:
	$DarkKnightButton.material.set_shader_parameter("outline_enabled", false)
