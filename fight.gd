extends Node2D

var charactername: String
var health: int
var mana: int
var namesarray: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var enemylist: Array[String] = ["Blob", "Gobelin", "Dark Knight", "Ghost"]
var healtharray: Array[int] = [100, 80, 120, 70]
var manaarray: Array[int] = [50, 150, 30, 120]
var weaponsarray: Array[String] = ["Dague", "Baton", "Epee", "Masse"]
var weaponsdamagesarray: Array[int] = [6, 2, 8, 4]

func _ready():
	for n in range(namesarray.size()): #b : 1 pour fichier importé
		print (namesarray[n])
		#create player for each
		#add UI elements
	for e in range(enemylist.size()):
		print (enemylist[e])
		#create enemy for each
		#duplicate enemy
		#add UI elements
	print ("Fini")
	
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
	
