extends Node2D

var character_name: String
var health: int
var mana: int
var player_name_array: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var player_health_array: Array[int] = [100, 80, 120, 70]
var player_mana_array: Array[int] = [50, 150, 30, 120]
var weapons_array: Array[String] = ["Dague", "Baton", "Epee", "Masse"]
var weapons_damages_array: Array[int] = [6, 2, 8, 4]
var enemy_name_array: Array[String] = ["Blob", "Gobelin", "Ghost", "Dark Knight"]
var enemy_health_array: Array[int] = [10, 30, 50, 150]

func _ready():
	
	#Initialisation de l'UI Joueur
	for n in range(4): #b : 1 pour fichier importé
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque joueur
		var dynamic_node = get_node("PlayerUI/Player %d" % (n + 1))
		#Affiche le noeud Player correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("PlayerName").text = player_name_array[n]
		dynamic_node.get_node("HP_Text").text = str(player_health_array[n]) + "/" + str(player_health_array[n])
		dynamic_node.get_node("MP_Text").text = str(player_mana_array[n]) + "/" + str(player_mana_array[n])
		
	#Initialisation de l'UI des Ennemis
	for e in range(4): #b : 1 pour fichier importé
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque ennemi
		var dynamic_node = get_node("EnemyUI/Enemy %d" % (e + 1))
		# Affiche le noeud Enemy correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("EnemyName").text = enemy_name_array[e]
		dynamic_node.get_node("HP_Text_Enemy").text = str(enemy_health_array [e])
	
#ajout classe pour creature	
#random weigthed pour décision monstre
	
	turn()

func _process(delta: float) -> void:
	# Quand c'est à notre tour
	#is_action_pressed
	#gauche droite bas haut
	pass

func turn():
	#remove buff def
	
	# Fusionne les 2 tableaux pour compter le nombre total de créatures en jeu
	var everyone: Array[String] = enemy_name_array + player_name_array
	var nombre_creatures: int = everyone.size()
	var initiative: Array[String]
	print(everyone)
	print(str(nombre_creatures))
	
	# une fois sélectionne on retire du tableau pour mettre dans le tableau d'initiative
	# quand le tableau est vide on recommence
	for c in range(nombre_creatures):
		var chosen_name: String = everyone[randi() % everyone.size()]
		initiative.append(chosen_name)
		everyone.erase(chosen_name)
	print(initiative)
	
	#for t in range(nombre_creatures):
		# Check si le nom appartient a player ou enemy
	
func atk():
	#read weapon dmg
	#DMG arme contre target
	pass
	
func def():
	#If attacked before next turn
	#DMG reduced
	pass

func magie():
	#DMG const contre targets
	#DMG augmente avec niveaux +1 par NIV
	pass

func popo():
	#Rend X pv a target
	pass
	
func win():
	#if win
	#award level
	#award items
	pass
	
