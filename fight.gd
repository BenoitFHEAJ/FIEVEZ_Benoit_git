extends Node2D

var hero_name_array: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var hero_health_array: Array[int] = [100, 80, 120, 70]
var hero_mana_array: Array[int] = [50, 150, 30, 120]
var weapons_array: Array[String] = ["Dague", "Baton", "Epee", "Masse"]
var weapons_damages_array: Array[int] = [6, 2, 8, 4]
var fixed_damages_array: Array[int] = [5, 10, 15, 25]
var enemy_name_array: Array[String] = ["Blob", "Gobelin", "Ghost", "Dark Knight"]
var enemy_health_array: Array[int] = [10, 30, 50, 150]
var enemy_mana_array: Array[int] = [0, 0, 0, 0]
var heroes: Array[Character]
var enemies: Array[Character]

func _ready():
	
	# Initialisation des joueurs par la function init de class Character
	for h in hero_name_array.size():
		var name: String = hero_name_array.get(h)
		var max_hp: int = hero_health_array.get(h)
		var max_mp: int  = hero_mana_array.get(h)
		var hero := Character.new(true, name, max_hp, max_mp)
		heroes.append(hero)
	
	# Initialisation des ennemis par la function init de class Character
	for e in enemy_name_array.size():
		var name: String = enemy_name_array.get(e)
		var max_hp: int = enemy_health_array.get(e)
		var max_mp: int  = enemy_mana_array.get(e)
		var enemy := Character.new(false, name, max_hp, max_mp)
		enemies.append(enemy)
	
	# Equipements des armes (Je sépare du init pour avoir une seul fonction qui mets l'arme à jour
	for w in heroes.size():
		var weapon_name = weapons_array.get(w)
		var weapon_damage = weapons_damages_array.get(w)
		heroes.get(w).equip_weapon(weapon_name, weapon_damage)
		
	for w in enemies.size():
		var weapon_name = "Rien"
		var weapon_damage = fixed_damages_array.get(w)
		enemies.get(w).equip_weapon(weapon_name, weapon_damage)
	
	# Initialisation de l'UI des Heros
	for n in range(4): #b : 1 pour fichier importé
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque joueur
		var dynamic_node = get_node("PlayerUI/Player %d" % (n + 1))
		#Affiche le noeud Player correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("PlayerName").text = hero_name_array.get(n)
		dynamic_node.get_node("HP_Text").text = str(hero_health_array.get(n)) + "/" + str(hero_health_array.get(n))
		dynamic_node.get_node("MP_Text").text = str(hero_mana_array.get(n)) + "/" + str(hero_mana_array.get(n))
		
	# Initialisation de l'UI des Ennemis
	for e in range(4): #b : 1 pour fichier importé
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque ennemi
		var dynamic_node = get_node("EnemyUI/Enemy %d" % (e + 1))
		# Affiche le noeud Enemy correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("EnemyName").text = enemy_name_array.get(e)
		dynamic_node.get_node("HP_Text_Enemy").text = str(enemy_health_array.get(e))
		
#random weigthed pour décision monstre
	for w in heroes.size():
		heroes.get(w).get_status()
	turn()

func _process(delta: float) -> void:
	# Quand c'est à notre tour
	#is_action_pressed
	#gauche droite bas haut
	pass

func turn():
	#remove buff def
	
	var heroes: Array[Character]
	var enemies: Array[Character]
	
	# Fusionne les 2 tableaux pour compter le nombre total de créatures en jeu
	var everyone: Array[String] = enemy_name_array + hero_name_array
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
	
