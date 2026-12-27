extends Node2D

# Variables des heros
# Export pour choisir a la main des instances de hero
@export var hero_scene_1 : PackedScene
@export var hero_scene_2 : PackedScene
@export var hero_scene_3 : PackedScene
@export var hero_scene_4 : PackedScene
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
@export var enemy_scene_1 : PackedScene
@export var enemy_scene_2 : PackedScene
@export var enemy_scene_3 : PackedScene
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
	equip_weapon() # Equipements des armes 
	init_ui_hero() # Initialisation de l'UI des Heros
	init_ui_enemy() # Initialisation de l'UI des Ennemis
	#var hero := Character.new(true, vec2, name, max_hp, max_mp)
	#var enemy := Character.new(false, vec2, name, max_hp, max_mp)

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

# Rempli les différents variables enemy_*_array
func set_var_enemy():

# On récupère les packed scenes et on mets dans tableau enemy_scenes_array
	for h in range (4):
		var scene = get("enemy_scene_%d" % (h + 1))
		if scene != null:
			enemy_scenes_array.append(scene)
	# Print debug enemy_scenes_array
	print("enemy Scenes :")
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

# Prépare les barre de vie et l'interface coté Hero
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
func equip_weapon():
	pass
	# Je sépare du init pour avoir une seul fonction qui mets l'arme à jour
	#for w in hero_Chara_array.size():
		#var weapon_name = hero_weapons_array.get(w)
		#var weapon_damage = hero_weapons_damages_array.get(w)
		#hero_Chara_array.get(w).equip_weapon(weapon_name, weapon_damage)
	#
	## Assignation des dégats pour les ennemies
	#for w in enemy_Chara_array.size():
		#var weapon_name = enemy_weapons_array.get(w)
		#var weapon_damage = enemy_weapons_damages_array.get(w)
		#enemy_Chara_array.get(w).equip_weapon(weapon_name, weapon_damage)
		
func win():
	# award level
	# award items
	# Goes Back to game scene
	print ("GG t'as gagné !")
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
	return
	
func lose():
	print ("Bouuuh t'as perdu...")
	get_tree().change_scene_to_file("res://Scenes/gameover.tscn")
