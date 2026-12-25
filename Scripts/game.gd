extends Node2D

var number_of_fights: int
var encounter_type: Dictionary = {"Normal_Fight", "Elite_Fight", "Shop", "Event"}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Quand c'est à notre tour
	
	#Définition des binds
	#is_action_pressed 
	#gauche droite bas haut
	
	# if fight
	number_of_fights + 1
	get_tree().change_scene_to_file("res://Scenes/fight.tscn")
	# appel de get tree avec arguments donnant le nombre de monstre ?
	# Ou alors juste donner le nombre de combat et le type de combat (si élite) 
	# et la scene fight gère les pools de mmonstre
	
	# Pool de Combat facile les 3 premiers combats
	pass
