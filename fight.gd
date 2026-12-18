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
		# Récupère de facon dynamique les différents noeuds
		var dynamic_node = get_node("PlayerUI/Player %d" % (n + 1))
		#Affiche le noeud Player correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("PlayerName").text = player_name_array[n]
		dynamic_node.get_node("HP_Text").text = str(player_health_array[n]) + "/" + str(player_health_array[n])
		dynamic_node.get_node("MP_Text").text = str(player_mana_array[n]) + "/" + str(player_mana_array[n])
		
	#Initialisation de l'UI des Ennemis
	for e in range(4): #b : 1 pour fichier importé
		# Récupère de facon dynamique les différents noeuds
		var dynamic_node = get_node("EnemyUI/Enemy %d" % (e + 1))
		#Affiche le noeud Enemy correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("EnemyName").text = enemy_name_array[e]
		dynamic_node.get_node("HP_Text_Enemy").text = str(enemy_health_array [e])
	
func turn():
	#p rend la liste des joueurs et ennemis 
	# leur donne une position aléatoire dans le tableau initiative
	# quand fini incrémente le tour de +1 et recommence
	pass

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
	
