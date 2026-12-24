extends TextureButton

func _ready() -> void:
	$GobelinButton.mouse_entered.connect(_on_mouse_entered)
	$GobelinButton.mouse_exited.connect(_on_mouse_exited)

# Hovered
func _on_mouse_entered() -> void: 
	$GobelinButton.material.set_shader_parameter("outline_enabled", true)

# Un-Hovered
func _on_mouse_exited() -> void:
	$GobelinButton.material.set_shader_parameter("outline_enabled", false)
