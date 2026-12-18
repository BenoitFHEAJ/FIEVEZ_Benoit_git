extends Node2D

var character_name: String
var health: int
var mana: int
var player_name_array: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var player_health_array: Array[int] = [100, 80, 120, 70]
var player_mana_array: Array[int] = [50, 150, 30, 120]
var weapons_array: Array[String] = ["Dague", "Baton", "Epee", "Masse"]
var weapons_damages_array: Array[int] = [6, 2, 8, 4]
var enemy_list: Array[String] = ["Blob", "Gobelin", "Dark Knight", "Ghost"]

func _ready():
	#Initialisation de l'UI
	for n in range(4): #b : 1 pour fichier importé
		var dynamic_node = get_node("PlayerUI/Player %d" % (n + 1))
		dynamic_node.visible = true
		dynamic_node.get_node("PlayerName").text = player_name_array[n]
		dynamic_node.get_node("HP_Text").text = str(player_health_array[n])
		dynamic_node.get_node("MP_Text").text = str(player_mana_array[n])
		
		#print_debug(DynamicNode)
	
		#add UI elements
	for e in range(enemy_list.size()):
		print (enemy_list[e])
		#create enemy for each
		#duplicate enemy
		#add UI elements
	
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
	
