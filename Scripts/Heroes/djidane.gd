class_name Thief
extends TextureRect

# Je donne des valeurs par défaut mais on peux ajuster soi meme dans inspecteur
@export var hero_name: String = "Djidane"
@export var hero_health: int = 100
@export var hero_mana:  int = 50
@export var hero_weapon_name: String = "Dague"
@export var hero_weapon_damage: int = 6

#func Thief_Skill
#Vol
#Vitesse

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
