extends Node2D

@export var hero_scene_1 : PackedScene
@export var hero_scene_2 : PackedScene
@export var hero_scene_3 : PackedScene
@export var hero_scene_4 : PackedScene

@export var enemy_scene_1 : PackedScene
@export var enemy_scene_2 : PackedScene
@export var enemy_scene_3 : PackedScene
@export var enemy_scene_4 : PackedScene

# TODO générer les array de stat hero name via fichier
# Variables heros

#var hero_1:Character 
#var hero_2:Character 
#var hero_3:Character 
#var hero_4:Character 

var hero_node_array: Array[Node]
var hero_name_array: Array[String]
var hero_health_array: Array[int]
var hero_mana_array: Array[int]
var weapons_array: Array[String]
var weapons_damages_array: Array[int]
# Variables enemies
var enemy_name_array: Array[String] = ["Blob",] #"Gobelin", "Ghost", "Dark Knight"]
var enemy_health_array: Array[int] = [20, 30, 50, 150]
var enemy_mana_array: Array[int] = [0, 0, 0, 0]
var fixed_damages_array: Array[int] = [5, 10, 15, 25]
#var fixed_damages_array: Array[int] = [100, 100,100, 100] # Hard Mode LOL
# Sont remplie dans turn()

var enemies: Array[Character]

func _ready():
	pass
	#set_var_heroes() # Work In Progress Not Used
	#set_var_enemies() # Work In Progress Not Used
	#init_character_heroes() # Initalisation Character et tableau heroes
	#init_character_enemies() # Initalisation Character et tableau enemies
	#equip_weapon() # Equipements des armes 
	#init_UI_heroes() # Initialisation de l'UI des Heros
	#init_UI_enemies() # Initialisation de l'UI des Ennemis
	
	# Montre les stats des héros
	print("\n")

	# Démarrage du combat avec la fonction "turn" 
	# turn()
	
func set_var_heroes():
	pass
	# TODO
	
	# Pas d'instantiate pour hero car unique + conserver level
	#for h in range(heroes.size()):
		#var hero = get("hero_scene_%d" % (h + 1))
#
		#hero_name_array.append(hero)
		#hero_node_array.append(hero)
		#hero_health_array.append(hero)
		#hero_mana_array.append(hero)
		#weapons_array.append(hero)
		#weapons_damages_array.append(hero)
#
		#
		#print(hero) 
		#if h <= 1: # Ajout dans les 2 premiers d'emplacement de sprite
			#$HeroesSpriteContainer/TopHBoxContainer.add_child(hero)
		#elif h >= 2: # Ajout dans les 2 emplacement de sprite suivant
			#$HeroesSpriteContainer/BotHBoxContainer.add_child(hero)
		
func set_var_enemies():
	pass
	# TODO
	 #enemy_name_array: Array[String] = ["Blob"] #"Gobelin", "Ghost", "Dark Knight"]
	 #enemy_node_array: Array[Node]
	 #enemy_health_array: Array[int] = [20, 30, 50, 150]
	 #enemy_mana_array: Array[int] = [0, 0, 0, 0]
	 #fixed_damages_array: Array[int] = [5, 10, 15, 25]
	 #fixed_damages_array: Array[int] = [100, 100,100, 100] # Hard Mode LOL


# Initialisation des instances Character des heroes et remplissage du tableau heroes
func init_character_heroes():
	pass
	##TODO trouver une méthode moins crade pour remplir node_array
	#var node_array: Array[String] = [
	#"HeroesSpriteContainer/BotHBoxContainer/DjidaneSprite",
	#"HeroesSpriteContainer/TopHBoxContainer/BibiSprite",
	#"HeroesSpriteContainer/TopHBoxContainer/SteinerSprite",
	#"HeroesSpriteContainer/BotHBoxContainer/DaggaSprite",
	#]
	#
	#for h in hero_name_array.size():
		#var name: String = hero_name_array.get(h)
		## Le nommage des noeuds de sprite est super important à cause de la ligne suivante
		#var node = get_node(node_array.get(h))
		#print (node)
		#var vec2: Vector2 = node.global_position
		#print (name, " : ",vec2)
		#var max_hp: int = hero_health_array.get(h)
		#var max_mp: int  = hero_mana_array.get(h)
		#var hero := Character.new(true, vec2, name, max_hp, max_mp)
		#heroes.append(hero)

# Initialisation des instances Character des enemies et remplissage du tableau enemies
func init_character_enemies():
	pass
	##TODO trouver une méthode moins crade pour remplir node_array
	#var node_array: Array[String] = [
	#"EnemiesSpriteContainer/TopHBoxContainer/BlobSprite",
	#"EnemiesSpriteContainer/BotHBoxContainer/GobelinSprite",
	#"EnemiesSpriteContainer/BotHBoxContainer/GhostSprite",
	#"EnemiesSpriteContainer/TopHBoxContainer/BlackNightSprite",
	#]
	#
	## On ajoute un nombre d'enemies par apport au nombre de noms présents dans enemy_name_array
	#for e in enemy_name_array.size():
		#var name: String = enemy_name_array.get(e)
		#var node = get_node(node_array.get(e))
		#var vec2: Vector2 = node.global_position
		#var max_hp: int = enemy_health_array.get(e)
		#var max_mp: int  = enemy_mana_array.get(e)
		#var enemy := Character.new(false, vec2, name, max_hp, max_mp)
		#enemies.append(enemy)
#
## Equipements des armes 
func equip_weapon():
	pass
	## Je sépare du init pour avoir une seul fonction qui mets l'arme à jour
	#for w in heroes.size():
		#var weapon_name = weapons_array.get(w)
		#var weapon_damage = weapons_damages_array.get(w)
		#heroes.get(w).equip_weapon(weapon_name, weapon_damage)
	#
	## Assignation des dégats pour les ennemies
	#for w in enemies.size():
		#var weapon_name = "Rien"
		#var weapon_damage = fixed_damages_array.get(w)
		#enemies.get(w).equip_weapon(weapon_name, weapon_damage)
#
## Initialisation de l'UI des Heros
func init_UI_heroes():
	pass
	## Boucle pour parcourir tableau heroes
	#for h in heroes.size(): #b : 1 pour fichier importé
		## Récupère de facon dynamique les noeuds HboxContainer pour chaque joueur
		#var dynamic_node = get_node("PlayerUI/Player %d" % (h + 1))
		##Affiche le noeud Player correspondant et défini la valeur HP et MP
		#dynamic_node.visible = true
		#dynamic_node.get_node("PlayerName").text = hero_name_array.get(h)
		#dynamic_node.get_node("HP_Text").text = str(hero_health_array.get(h)) + "/" + str(hero_health_array.get(h))
		#dynamic_node.get_node("MP_Text").text = str(hero_mana_array.get(h)) + "/" + str(hero_mana_array.get(h))
#
## Initialisation de l'UI des Ennemis
func init_UI_enemies():
	pass
	#for e in enemies.size(): #b : 1 pour fichier importé
		## Récupère de facon dynamique les noeuds HboxContainer pour chaque ennemi
		#var dynamic_node = get_node("EnemyUI/Enemy %d" % (e + 1))
		## Affiche le noeud Enemy correspondant et défini la valeur HP et MP
		#dynamic_node.visible = true
		#dynamic_node.get_node("EnemyName").text = enemy_name_array.get(e)
		#dynamic_node.get_node("HP_Text_Enemy").text = str(enemy_health_array.get(e))
#
#
func turn():
	pass
	## Check si une équipe est éliminée
	#if enemies.size() == 0:
		#win()
		#return
	#elif heroes.size() == 0:
		#lose()
		#return
	## Fusionne les 2 tableaux pour compter le nombre total de character en jeu
	## Je garde ces variables ici pour moduler en fonction des morts ou nombres de character
	#var everyone: Array[Character] = heroes + enemies
	#var character_number: int = everyone.size()
	#var initiative: Array[Character]
	#
	## On choisit un Character aléatoire dans la tableau fusionné
	## On le retire du tableau 'everyone' pour ne plus resélectionner le meme
	## On ajoute l'élement retirer au second tableau 'initiative'
	#print ("\nOrdre d'initiative : ")
	#for c in range(character_number):
		#var chosen_name: Character = everyone[randi() % everyone.size()]
		#initiative.append(chosen_name)
		#everyone.erase(chosen_name)
		#print(c + 1,") ", initiative[c].name)
	#
	## Annonce le début du tour
	#print ("\nLe tour commence : ")
	#
	## Chaque character effectue 1 action par tour
	#for i in range(character_number):
		## Check si une équipe est éliminée
		#if enemies.size() == 0:
			#win()
			#return
		#elif heroes.size() == 0:
			#lose()
			#return
		## Ajout de variable "active_character" pour simplifier la lecture du code
		#var active_character: Character = initiative[i]
		#print("C'est au tour de ", active_character.name, " ! ")
		## Remove buff def si le personnage se défendait
		#active_character.isdefending = false
		## On vérifie si le character est un joueur et on stop jusqu'à l'action
		#if active_character.isplayer == true:
			#$ACTIONS.visible = true
			#$Sounds/HeroTurn.playing = true
			#$TourMessage.visible = true
			#atk(active_character)
		## Sinon l'ennemi attaque et choisi aléatoirement son action
		#else: 
			#$ACTIONS.visible = false 
			#var rng = RandomNumberGenerator.new()
			## Possibilité d'actions
			#var actions_array = [atk(active_character), def(active_character)]
			## Poids/Chance de faire les actions en question
			#var weights = PackedFloat32Array([1, 0.25])
			## Plus de chance d'attaquer que se défendre
			#actions_array[rng.rand_weighted(weights)]
	## Recommence un tour
	#turn()
		#
func atk(p_character: Character):
	pass
	#var attacker = p_character
	#var target_array
#
	## Si le character est un joueur
	#if attacker.isplayer == true:
		#target_array = enemies
	## Si le character n'est PAS un joueur
	#else:
		#target_array = heroes
	#
	## TODO Appliquer une priorité d'attaque en fonction des PV
	## var weights = PackedFloat32Array([1, 0.25]) 
	#
	## Choix d'une cible aléatoire
	#var target = target_array[randi() % target_array.size()] # Cible Alea
	## Rempli la variable avec dégats arme du character
	#var dmg_done:int = attacker.weapon_damage 
	#
	##Affiche Un message indiquant qui tape qui et les dégats
	#print( 
	#attacker.name, " attaque ", target.name, " ! ",
	#attacker.name, " inflige ", attacker.weapon_damage, " dégâts...",
	#)
	#anim_atk(attacker, target)
	#
	## Les PV de la cible vont etre changé dans la classe
	#target.healthchange(dmg_done) 
	#if target.isalive == false:
		#target_array.erase(target) # Efface la cible du tableau
#
#func anim_atk(p_attacker: Character, p_target: Character):
	#var attacker = p_attacker
	#var target = p_target
	#var vec2_initial = attacker.pos_vec2
	#var SPEED: float = 100
	#var x: float = attacker.pos_vec2.x         
	#var y: float = attacker.pos_vec2.y   
	#look_at(target.pos_vec2)
	#await get_tree().create_timer(3.0).timeout
	## move_toward(attacker.pos_vec2, target.pos_vec2, SPEED)
#
	## move_toward(attacker.pos_vec2, vec2_initial, SPEED)
	#
	#pass

func def(p_character: Character):
	print(p_character.name, " Se défend")
	# Quand la variable isdefending est vrai le joueur recevra moitié moins de dégats.
	p_character.isdefending = true

func magie(p_character: Character):
	#DMG const contre targets
	#DMG augmente avec niveaux +1 par NIV
	pass

func popo(p_character: Character):
	# Rend X pv a target
	pass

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

# Signal
func _on_attack_button_pressed() -> void:
	pass # Replace with function body.
