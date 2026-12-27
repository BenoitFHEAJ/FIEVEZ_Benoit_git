class_name Knight
extends TextureRect

# Je donne des valeurs par défaut mais on peux ajuster soi meme dans inspecteur
@export var hero_name: String = "Steiner"
@export var hero_health: int = 120
@export var hero_mana: int = 30
@export var hero_weapon_name: String = "Epee"
@export var hero_weapon_damage: int = 8

#func MagiLame
#feu
#glace
#foudre
#
#func Escrime
#taillade

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
