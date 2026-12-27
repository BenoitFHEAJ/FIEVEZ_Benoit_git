class_name White_Mage
extends TextureRect

# Je donne des valeurs par défaut mais on peux ajuster soi meme dans inspecteur
@export var hero_name: String = "Dagga"
@export var hero_health: int = 70
@export var hero_mana: int = 120
@export var hero_weapon_name:  String = "Masse"
@export var hero_weapon_damage: int = 4

#func magie_blanche
#soin
#dispell
#gros soin

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
