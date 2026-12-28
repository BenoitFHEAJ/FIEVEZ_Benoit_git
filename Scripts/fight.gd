extends Node2D

# Variables des heros
# Export pour choisir a la main des instances de hero
# Les Scenes sont choisies dans l'inspecteur
@export var hero_scene_1 : PackedScene = load("res://Scenes/Heroes/djidane.tscn") # Adaptation Rendu
@export var hero_scene_2 : PackedScene = load("res://Scenes/Heroes/bibi.tscn") # Adaptation Rendu
@export var hero_scene_3 : PackedScene = load("res://Scenes/Heroes/steiner.tscn") # Adaptation Rendu
@export var hero_scene_4 : PackedScene = load("res://Scenes/Heroes/dagga.tscn") # Adaptation Rendu
var hero_scenes_array: Array[PackedScene]
var hero_node_array: Array[Node]
var hero_name_array: Array[String]
var hero_health_array: Array[int]
var hero_mana_array: Array[int]
var hero_vec2_array: Array[Vector2]
var hero_Chara_array: Array[Character]
var hero_weapons_array: Array[String]
var hero_weapons_damages_array: Array[int]

# Variables des enemy
# Export pour choisir a la main des instances de enemy
# Les Scenes sont choisies dans l'inspecteur
@export var enemy_scene_1 : PackedScene = load("res://Scenes/Enemies/blob.tscn") # Adaptation Rendu
@export var enemy_scene_2 : PackedScene = load("res://Scenes/Enemies/blob.tscn") # Adaptation Rendu
@export var enemy_scene_3 : PackedScene = load("res://Scenes/Enemies/gobelin.tscn") # Adaptation Rendu
@export var enemy_scene_4 : PackedScene
var enemy_scenes_array: Array[PackedScene]
var enemy_node_array: Array[Node]
var enemy_name_array: Array[String]
var enemy_health_array: Array[int]
var enemy_mana_array: Array[int]
var enemy_vec2_array: Array[Vector2]
var enemy_Chara_array: Array[Character]
var enemy_weapons_array: Array[String]
var enemy_weapons_damages_array: Array[int]

func _ready() -> void:
	
	set_var_hero() # Rempli les différents hero_*_array
	set_var_enemy() # Rempli les différents enemy_*_array
	init_character_hero() # Initalisation Character et tableau hero_Chara_array
	init_character_enemy() # Initalisation Character et tableau enemy_Chara_array
	print (">>>Initialisation des personnages terminée !<<<\n")
	equip_weapon() # Equipements des armes 
	print (">>>Equipments des armes pour les personnages terminé !<<<\n")
	init_ui_hero() # Initialisation de l'UI des Heros
	init_ui_enemy() # Initialisation de l'UI des Ennemis
	print (">>>UI initialisée !<<<\n")
	turn() # Débute le tour

# Rempli les différents variables hero_*_array
func set_var_hero():
	# On récupère les packed scenes et on mets dans tableau hero_scenes_array
	for h in range (4):
		var scene = get("hero_scene_%d" % (h + 1))
		if scene != null:
			hero_scenes_array.append(scene)
	# Print debug hero_scenes_array
	print("Hero Scenes :")
	for h in range(hero_scenes_array.size()):
		print(h + 1, ") ", hero_scenes_array.get(h))
		
	# Pour chaque packed scene on crée un enfant dans heroSpriteContainer
	# On alimente le tableau hero_node_array
	for h in range(hero_scenes_array.size()):
		var hero_insta = hero_scenes_array.get(h).instantiate()
		if h <= 1: # 0 et 1 container du haut
			var topcontainer = $HeroSpriteContainer/TopHBoxContainer
			topcontainer.add_child(hero_insta)
			var node = topcontainer.get_child(h)
			hero_node_array.append(node)
		elif h <= 3: # 2 et 3 container du bas
			var botcontainer = $HeroSpriteContainer/BotHBoxContainer
			botcontainer.add_child(hero_insta)
			# h - 2 car index des noeuds va commencer à 0 dans botcontainer
			# h aura une valeur de 2 a minima en entrant dans cette boucle
			var node = botcontainer.get_child(h - 2)
			hero_node_array.append(node)
	
	# Print debug hero_node_array
	print("Hero Node :")
	for h in range(hero_node_array.size()):
		print (h + 1, ") ", hero_node_array.get(h))
	
	# On alimente le tableau hero_name_array
	for h in range(hero_node_array.size()):
		var node = hero_node_array.get(h)
		var name = node.hero_name
		hero_name_array.append(name)
	# Print debug hero_name_array
	print("Hero Name :")
	for h in range(hero_name_array.size()):
		print (h + 1, ") ", hero_name_array.get(h))
	
	# On alimente le tableau hero_health_array
	for h in range(hero_node_array.size()):
		var node = hero_node_array.get(h)
		var health = node.hero_health
		hero_health_array.append(health)
	# Print debug hero_health_array
	print("Hero Health :")
	for h in range(hero_health_array.size()):
		print (h + 1, ") ", hero_health_array.get(h))

	# On alimente le tableau hero_mana_array
	for h in range(hero_node_array.size()):
		var node = hero_node_array.get(h)
		var mana = node.hero_mana
		hero_mana_array.append(mana)
	# Print debug hero_mana_array
	print("Hero Mana :")
	for h in range(hero_mana_array.size()):
		print (h + 1, ") ", hero_mana_array.get(h))
	
	# On alimente le tableau hero_vec2_array
	for h in range(hero_node_array.size()):
		var node = hero_node_array.get(h)
		var vec2 = node.global_position #TODO Renvoie la meme position pour tous à corriger
		hero_vec2_array.append(vec2)
	# Print debug hero_vec2_array
	print("Hero Vec2 :")
	for h in range(hero_vec2_array.size()):
		print (h + 1, ") ", hero_vec2_array.get(h))


	# On alimente le tableau hero_weapons_array
	for h in range(hero_node_array.size()):
		var node = hero_node_array.get(h)
		var weapon_name = node.hero_weapon_name
		hero_weapons_array.append(weapon_name)
	# Print debug hero_weapons_array
	print("Hero Weapons :")
	for h in range(hero_weapons_array.size()):
		print (h + 1, ") ", hero_weapons_array.get(h))


	# On alimente le tableau hero_weapons_damages_array
	for h in range(hero_node_array.size()):
		var node = hero_node_array.get(h)
		var weapon_dmg = node.hero_weapon_damage
		hero_weapons_damages_array.append(weapon_dmg)
	# Print debug hero_weapons_damages_array
	print("Hero Weapons Damages :")
	for h in range(hero_weapons_damages_array.size()):
		print (h + 1, ") ", hero_weapons_damages_array.get(h))

# Rempli les différents variables enemy_*_array
func set_var_enemy():

	# On récupère les packed scenes et on mets dans tableau enemy_scenes_array
	for h in range (4):
		var scene = get("enemy_scene_%d" % (h + 1))
		if scene != null:
			enemy_scenes_array.append(scene)
	# Print debug enemy_scenes_array
	print("Enemy Scenes :")
	for h in range(enemy_scenes_array.size()):
		print(h + 1, ") ", enemy_scenes_array.get(h))
	
	# Pour chaque packed scene on crée un enfant dans enemySpriteContainer
	# On alimente le tableau enemy_node_array
	for h in range(enemy_scenes_array.size()):
		var enemy_insta = enemy_scenes_array.get(h).instantiate()
		if h <= 1: # 0 et 1 container du haut
			var topcontainer = $EnemySpriteContainer/TopHBoxContainer
			topcontainer.add_child(enemy_insta)
			var node = topcontainer.get_child(h)
			enemy_node_array.append(node)
		elif h <= 3: # 2 et 3 container du bas
			var botcontainer = $EnemySpriteContainer/BotHBoxContainer
			botcontainer.add_child(enemy_insta)
			# h - 2 car index des noeuds va commencer à 0 dans botcontainer
			# h aura une valeur de 2 a minima en entrant dans cette boucle
			var node = botcontainer.get_child(h - 2)
			enemy_node_array.append(node)

	# Print debug enemy_node_array
	print("Enemy Node :")
	for h in range(enemy_node_array.size()):
		print (h + 1, ") ", enemy_node_array.get(h))

	# On alimente le tableau enemy_name_array
	for h in range(enemy_node_array.size()):
		var node = enemy_node_array.get(h)
		var name = node.enemy_name
		enemy_name_array.append(name)
	# Print debug enemy_name_array
	print("Enemy Name :")
	for h in range(enemy_name_array.size()):
		print (h + 1, ") ", enemy_name_array.get(h))

	# On alimente le tableau enemy_health_array
	for h in range(enemy_node_array.size()):
		var node = enemy_node_array.get(h)
		var health = node.enemy_health
		enemy_health_array.append(health)
	# Print debug enemy_health_array
	print("Enemy Health :")
	for h in range(enemy_health_array.size()):
		print (h + 1, ") ", enemy_health_array.get(h))

	# On alimente le tableau enemy_mana_array
	for h in range(enemy_node_array.size()):
		var node = enemy_node_array.get(h)
		var mana = node.enemy_mana
		enemy_mana_array.append(mana)
	# Print debug enemy_mana_array
	print("Enemy Mana :")
	for h in range(enemy_mana_array.size()):
		print (h + 1, ") ", enemy_mana_array.get(h))

	# On alimente le tableau enemy_vec2_array
	for h in range(enemy_node_array.size()):
		var node = enemy_node_array.get(h)
		var vec2 = node.global_position #TODO Renvoie la meme position pour tous à corriger
		enemy_vec2_array.append(vec2)
	# Print debug enemy_vec2_array
	print("Enemy Vec2 :")
	for h in range(enemy_vec2_array.size()):
		print (h + 1, ") ", enemy_vec2_array.get(h))

	# On alimente le tableau enemy_weapons_array
	for h in range(enemy_node_array.size()):
		var node = enemy_node_array.get(h)
		var weapon_name = node.enemy_weapon_name
		enemy_weapons_array.append(weapon_name)
	# Print debug enemy_weapons_array
	print("Enemy Weapons :")
	for h in range(enemy_weapons_array.size()):
		print (h + 1, ") ", enemy_weapons_array.get(h))

	# On alimente le tableau enemy_weapons_damages_array
	for h in range(enemy_node_array.size()):
		var node = enemy_node_array.get(h)
		var weapon_dmg = node.enemy_weapon_damage
		enemy_weapons_damages_array.append(weapon_dmg)
	# Print debug enemy_weapons_damages_array
	print("Enemy Weapons Damages :")
	for h in range(enemy_weapons_damages_array.size()):
		print (h + 1, ") ", enemy_weapons_damages_array.get(h))

# Crée les personnages dans la class Character avec ishero = TRUE
func init_character_hero():
	# Maintenant qu'on a toutes les données nécessaires pour créer un Character avec la class
	# On alimente le tableau hero_Chara_array
	for h in range(hero_node_array.size()):
		var name = hero_name_array.get(h)
		var health = hero_health_array.get(h)
		var mana = hero_mana_array.get(h)
		var vec2 = hero_vec2_array.get(h)
		var node = hero_node_array.get(h)
		var hero = Character.new(true, name, health, mana, vec2, node) # Car Hero on mets true pour ishero dans Character
		hero_Chara_array.append(hero)
	# Print debug hero_Chara_array
	print("Hero Character (refcounted) :")
	for h in range(hero_Chara_array.size()):
		print (h + 1, ") ", hero_Chara_array.get(h))

# Crée les personnages dans la class Character avec ishero = FALSE
func init_character_enemy():
	# Maintenant qu'on a toutes les données nécessaires pour créer un Character avec la class
	# On alimente le tableau enemy_Chara_array
	for h in range(enemy_node_array.size()):
		var name = enemy_name_array.get(h)
		var health = enemy_health_array.get(h)
		var mana = enemy_mana_array.get(h)
		var vec2 = enemy_vec2_array.get(h)
		var node = enemy_node_array.get(h)
		var enemy = Character.new(false, name, health, mana, vec2, node) # Car enemy on mets false pour ishero dans Character
		enemy_Chara_array.append(enemy)
	# Print debug enemy_Chara_array
	print("Enemy Character (refcounted) :")
	for h in range(enemy_Chara_array.size()):
		print (h + 1, ") ", enemy_Chara_array.get(h))

# Prépare les barre de vie et l'interface coté Hero
func init_ui_hero():
	for h in hero_Chara_array.size():
		var hero = hero_Chara_array.get(h)
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque hero
		var dynamic_node = get_node("HeroUI/Hero %d" % (h + 1))
		#Affiche le noeud Hero correspondant et défini la valeur Health et Mana
		dynamic_node.visible = true
		dynamic_node.get_node("HeroName").text = hero.name
		dynamic_node.get_node("Health_Text").text = str(hero.health) + "/" + str(hero.max_health)
		dynamic_node.get_node("Mana_Text").text = str(hero.mana) + "/" + str(hero.max_mana)

# Prépare les barre de vie et l'interface coté enemy
func init_ui_enemy():
	for h in enemy_Chara_array.size():
		var enemy = enemy_Chara_array.get(h)
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque enemy
		var dynamic_node = get_node("EnemyUI/Enemy %d" % (h + 1))
		#Affiche le noeud Enemy correspondant et défini la valeur de Health
		dynamic_node.visible = true
		dynamic_node.get_node("EnemyName").text = enemy.name
		dynamic_node.get_node("Health_Text").text = str(enemy.health) + "/" + str(enemy.max_health)
		# Pas de Mana pour les ennemy
		# dynamic_node.get_node("Mana_Text").text = str(enemy.mana) + "/" + str(enemy.max_mana)

# Equipements des armes 
# Je sépare pour avoir une fonction dédiée à la mise à jour des armes
func equip_weapon():
	
	# Assignation Hero
	for w in hero_Chara_array.size():
		var hero = hero_Chara_array.get(w)
		var weapon_name = hero_weapons_array.get(w)
		var weapon_damage = hero_weapons_damages_array.get(w)
		hero.equip_weapon(weapon_name, weapon_damage)
		
	# Assignation Enemy
	for w in enemy_Chara_array.size():
		var enemy = enemy_Chara_array.get(w)
		var weapon_name = enemy_weapons_array.get(w)
		var weapon_damage = enemy_weapons_damages_array.get(w)
		enemy.equip_weapon(weapon_name, weapon_damage)
		
func turn():
	# Check si une équipe est éliminée #TODO amelio => func wincheck
	if enemy_Chara_array.size() == 0:
		win()
		return
	elif hero_Chara_array.size() == 0:
		lose()
		return
		
	# Fusionne les 2 tableaux pour compter le nombre total de character en jeu
	# Je garde ces variables ici pour moduler en fonction des morts ou nombres de character
	var everyone: Array[Character] = hero_Chara_array + enemy_Chara_array
	# Pour pouvoir diminuer le tableau sans compromettre le nombre de boucles
	var character_number: int = everyone.size() 
	var initiative: Array[Character]
	
	# On choisit un Character aléatoire dans la tableau fusionné
	# On le retire du tableau 'everyone' pour ne plus resélectionner le meme
	# On ajoute l'élement retirer au second tableau 'initiative'
	print ("\nOrdre d'initiative : ")
	for c in range(character_number):
		var chosen_name = everyone[randi() % everyone.size()]
		initiative.append(chosen_name)
		everyone.erase(chosen_name)
		print(c + 1,") ", initiative[c].name)
	
	# Annonce le début du tour
	print ("\nLe tour commence : ")
	$TourMessage.text = "Le tour commence !!!"
	$TourMessage.visible = true
	
	# Chaque character effectue 1 action par tour
	for i in range(character_number):
		# Check si une équipe est éliminée #TODO amelio => func wincheck
		if enemy_Chara_array.size() == 0:
			win()
			return
		elif hero_Chara_array.size() == 0:
			lose()
			return
			
		# Ajout de variable "active_character" pour simplifier la lecture du code
		var active_character = initiative.get(i)
		print("C'est au tour de ", active_character.name, " ! ")
		
		# Remove buff def si le personnage se défendait
		active_character.isdefending = false
		
		# On vérifie si le character est un joueur
		if active_character.ishero == true:
			hero_turn(active_character)
		# Sinon l'ennemi joue		 
		else:
			enemy_turn(active_character)

	# Recommence un tour
	await get_tree().create_timer(5.0).timeout
	turn()
	
func hero_turn(p_character):
	$Sounds/HeroTurn.playing = true
	$TourMessage.text = "A votre tour !"
	$TourMessage.visible = true
	$ACTIONS.visible = true
	await get_tree().create_timer(3.0).timeout
	
	var active_character = p_character
	var target_array = enemy_Chara_array
	atk(active_character, target_array)


func enemy_turn(p_character):
	$Sounds/EnemiesTurn.playing = true
	$TourMessage.text = "Au tour ennemi !"
	$TourMessage.visible = true
	$ACTIONS.visible = false 
	await get_tree().create_timer(3.0).timeout
	
	var active_character = p_character
	var target_array = hero_Chara_array
	
	## Fonction aléatoire pour choisir quel sera l'action a effectué
	var rng = RandomNumberGenerator.new()
	# Possibilité d'actions
	# Adaptation pour rendu
	var actions_array = [atk(active_character, target_array), def(active_character)]
	# Poids/Chance de faire les actions en question
	var weights = PackedFloat32Array([1, 0.25])
	# Plus de chance d'attaquer que se défendre grace aux weights et rand_weighted
	actions_array[rng.rand_weighted(weights)]
	
	# TODO Appliquer une priorité d'attaque en fonction des PV
	# var weights = PackedFloat32Array([1, 0.25]) 

func atk(p_character: Character, p_target_array):
	var attacker = p_character
	var target_array = p_target_array
	
	# Choix d'une cible aléatoire
	var target = target_array[randi() % target_array.size()] # Cible Alea
	# Rempli la variable avec les dégats de l'arme de attacker stocké dans Character
	var dmg_done:int = attacker.weapon_damage 
	
	#Affiche Un message indiquant qui tape qui et les dégats
	print( 
	attacker.name, " attaque ", target.name, " ! ",
	attacker.name, " inflige ", attacker.weapon_damage, " dégâts...",
	)
	# Joue une animation d'attaque
	anim_atk(attacker, target)
	
	# Les PV de la cible vont etre changé dans la classe
	target.healthchange(dmg_done) 
	update_ui()
	# Si la cible retourne un faux pour isalive => retirer du tableau
	if target.isalive == false:
		target_array.erase(target) # Efface la cible du tableau

func anim_atk(p_attacker: Character, p_target: Character):
	# Adaptation Rendu DNF
	pass
	
	#var attacker = p_attacker.node
	#var target = p_target.node
	#var start_position = p_attacker.position_vec2
	#
 	## Tourner vers la cible
	#attacker.pivot_offset = attacker.size / 2
	#var attacker_center = attacker.get_global_transform() * (attacker.size / 2)
	#var target_center = target.get_global_transform() * (target.size / 2)
	#var direction = target_center - attacker_center
	#attacker.rotation = direction.angle()  
	#
	#await get_tree().create_timer(1.0).timeout
	#
	## Avancer
	#var tween = create_tween()
	#tween.tween_property(attacker, "position", start_position + direction * 0.8, 0.4)
	#await tween.finished

func def(p_character: Character):
	print(p_character.name, " Se défend")
	# Quand la variable isdefending est vrai le joueur recevra moitié moins de dégats.
	p_character.isdefending = true

func magie(p_character: Character):
	#TODO work in progress
	# DMG zone contre targets
	#DMG augmente avec niveaux +1 par NIV
	pass

func popo(p_character: Character):
	#TODO work in progress
	# Rend X pv a target
	pass

# Mise à jour PV et Mana + enleve la ligne si qqun meurt
func update_ui():
	for h in hero_Chara_array.size():
		var hero = hero_Chara_array.get(h)
		var dynamic_node = get_node("HeroUI/Hero %d" % (h + 1))
	
		dynamic_node.get_node("Health_Text").text = str(hero.health) + "/" + str(hero.max_health)
		dynamic_node.get_node("Mana_Text").text = str(hero.mana) + "/" + str(hero.max_mana)
		# Indique KO quand HP atteigne 0
		if hero.health == 0:
			dynamic_node.get_node("Health_Text").text = "K.O"
			
	for h in enemy_Chara_array.size():
		var enemy = enemy_Chara_array.get(h)
		var dynamic_node = get_node("EnemyUI/Enemy %d" % (h + 1))
		dynamic_node.get_node("Health_Text").text = str(enemy.health) + "/" + str(enemy.max_health)
		# Cache la ligne quand les HP atteigne 0
		if enemy.health == 0:
			dynamic_node.visible = false

func win():
	# TODO award level
	# TODO award items
	
	# Adaptation pour rendu
	$TourMessage.text = "GG t'as gagné !"
	$TourMessage.visible = true
	await get_tree().create_timer(10.0).timeout
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
	# Adaptation pour rendu
	#print ("GG t'as gagné !")
	# Goes Back to game scene
	#get_tree().change_scene_to_file("res://Scenes/game.tscn")
	#return
	
func lose():
	print ("Bouuuh t'as perdu...")
	get_tree().change_scene_to_file("res://Scenes/gameover.tscn")
