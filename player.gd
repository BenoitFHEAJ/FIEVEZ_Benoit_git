class_name Player
extends RefCounted
var name: String
var health: int
var mana: int
var namesarray: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var healtharray: Array[int] = [100, 80, 120, 70]
var manaarray: Array[int] = [100, 80, 120, 70]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
