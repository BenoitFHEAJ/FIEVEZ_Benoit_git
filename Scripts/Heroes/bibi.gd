class_name Black_Mage
extends TextureRect

# Je donne des valeurs par défaut mais on peux ajuster soi meme dans inspecteur
@export var hero_name: String = "Bibi"
@export var hero_health: int = 80
@export var hero_mana: int = 150
@export var hero_weapon_name: String = "Baton"
@export var hero_weapon_damage: int = 2

#func magie_noir
#feu
#glace
#foudre

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
