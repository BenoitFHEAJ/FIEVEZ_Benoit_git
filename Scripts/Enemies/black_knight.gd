extends TextureRect

# Je donne des valeurs par défaut mais on peux ajuster soi meme dans inspecteur
@export var enemy_name: String = "Black Knight"
@export var enemy_health: int = 150
@export var enemy_mana: int = 1
@export var enemy_weapon_name: String = "Grande épée noire"
@export var enemy_weapon_damage: int = 25


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
