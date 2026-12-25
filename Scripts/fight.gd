extends Node2D

# TO DO générer les array de stat hero name via fichier
# Variables heros
var hero_name_array: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var hero_node_array: Array[Node]
var hero_health_array: Array[int] = [100, 80, 120, 70]
var hero_mana_array: Array[int] = [50, 150, 30, 120]
var weapons_array: Array[String] = ["Dague", "Baton", "Epee", "Masse"]
var weapons_damages_array: Array[int] = [6, 2, 8, 4]
# Variables enemies
var enemy_name_array: Array[String] = ["Blob"] #"Gobelin", "Ghost", "Dark Knight"]
var enemy_node_array: Array[Node]
var enemy_health_array: Array[int] = [10, 30, 50, 150]
var enemy_mana_array: Array[int] = [0, 0, 0, 0]
var fixed_damages_array: Array[int] = [5, 10, 15, 25]
#var fixed_damages_array: Array[int] = [100, 100,100, 100] # Hard Mode LOL
# Sont remplie dans turn()
var heroes: Array[Character]
var enemies: Array[Character]

func _ready():
	hero_node_array = [$DjidaneSprite, $BibiSprite, $SteinerSprite, $DaggaSprite]
	enemy_node_array = [$BlobSprite, $GobelinSprite, $GhostSprite, $DarkKnightSprite]
	
	# Initialisation instance Character et remplissage du tableau heroes
	for h in hero_name_array.size():
		var name: String = hero_name_array.get(h)
		var node = hero_node_array.get(h) 
		var vec2: Vector2 = node.global_position
		var max_hp: int = hero_health_array.get(h)
		var max_mp: int  = hero_mana_array.get(h)
		var hero := Character.new(true, vec2, name, max_hp, max_mp)
		heroes.append(hero)
	
	# Initialisation instance Character et remplissage du tableau ennemies
	for e in enemy_name_array.size():
		var name: String = enemy_name_array.get(e)
		var node = enemy_node_array.get(e) 
		var vec2: Vector2 = node.global_position
		var max_hp: int = enemy_health_array.get(e)
		var max_mp: int  = enemy_mana_array.get(e)
		var enemy := Character.new(false, vec2, name, max_hp, max_mp)
		enemies.append(enemy)
	
	# Equipements des armes 
	# Je sépare du init pour avoir une seul fonction qui mets l'arme à jour
	for w in heroes.size():
		var weapon_name = weapons_array.get(w)
		var weapon_damage = weapons_damages_array.get(w)
		heroes.get(w).equip_weapon(weapon_name, weapon_damage)
	
	# Assignation des dégats pour les ennemies
	for w in enemies.size():
		var weapon_name = "Rien"
		var weapon_damage = fixed_damages_array.get(w)
		enemies.get(w).equip_weapon(weapon_name, weapon_damage)
	
	# Initialisation de l'UI des Heros
	for h in heroes.size(): #b : 1 pour fichier importé
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque joueur
		var dynamic_node = get_node("PlayerUI/Player %d" % (h + 1))
		#Affiche le noeud Player correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("PlayerName").text = hero_name_array.get(h)
		dynamic_node.get_node("HP_Text").text = str(hero_health_array.get(h)) + "/" + str(hero_health_array.get(h))
		dynamic_node.get_node("MP_Text").text = str(hero_mana_array.get(h)) + "/" + str(hero_mana_array.get(h))
		
	# Initialisation de l'UI des Ennemis
	for e in enemies.size(): #b : 1 pour fichier importé
		# Récupère de facon dynamique les noeuds HboxContainer pour chaque ennemi
		var dynamic_node = get_node("EnemyUI/Enemy %d" % (e + 1))
		# Affiche le noeud Enemy correspondant et défini la valeur HP et MP
		dynamic_node.visible = true
		dynamic_node.get_node("EnemyName").text = enemy_name_array.get(e)
		dynamic_node.get_node("HP_Text_Enemy").text = str(enemy_health_array.get(e))
	
	# Montre les stats des héros
	print("\n")
	for w in heroes.size():
		heroes.get(w).get_status()
	
	# Démarrage du combat avec la fonction "turn" 
	turn()

func turn():
	
	# Check si une équipe est éliminée
	if enemies.size() == 0:
		win()
		return
	elif heroes.size() == 0:
		lose()
		return
	# Fusionne les 2 tableaux pour compter le nombre total de character en jeu
	# Je garde ces variables ici pour moduler en fonction des morts ou nombres de character
	var everyone: Array[Character] = heroes + enemies
	var character_number: int = everyone.size()
	var initiative: Array[Character]
	
	# On choisit un Character aléatoire dans la tableau fusionné
	# On le retire du tableau 'everyone' pour ne plus resélectionner le meme
	# On ajoute l'élement retirer au second tableau 'initiative'
	print ("\nOrdre d'initiative : ")
	for c in range(character_number):
		var chosen_name: Character = everyone[randi() % everyone.size()]
		initiative.append(chosen_name)
		everyone.erase(chosen_name)
		print(c + 1,") ", initiative[c].name)
	
	# Annonce le début du tour
	print ("\nLe tour commence : ")
	
	# Chaque character effectue 1 action par tour
	for i in range(character_number):
		# Check si une équipe est éliminée
		if enemies.size() == 0:
			win()
			return
		elif heroes.size() == 0:
			lose()
			return
		# Ajout de variable "active_character" pour simplifier la lecture du code
		var active_character: Character = initiative[i]
		print("C'est au tour de ", active_character.name, " ! ")
		# Remove buff def si le personnage se défendait
		active_character.isdefending = false
		# On vérifie si le character est un joueur et on stop jusqu'à l'action
		if active_character.isplayer == true:
			$ACTIONS.visible = true
			$Sounds/HeroTurn.playing = true
			$TourMessage.visible = true
			atk(active_character)
		# Sinon l'ennemi attaque et choisi aléatoirement son action
		else: 
			$ACTIONS.visible = false 
			var rng = RandomNumberGenerator.new()
			# Possibilité d'actions
			var actions_array = [atk(active_character), def(active_character)]
			# Poids/Chance de faire les actions en question
			var weights = PackedFloat32Array([1, 0.25])
			# Plus de chance d'attaquer que se défendre
			actions_array[rng.rand_weighted(weights)]
	# Recommence un tour
	turn()
		
func atk(p_character: Character):
	var attacker = p_character
	var target_array

	# Si le character est un joueur
	if attacker.isplayer == true:
		target_array = enemies
	# Si le character n'est PAS un joueur
	else:
		target_array = heroes
	
	# To Do Appliquer une priorité d'attaque en fonction des PV
	# var weights = PackedFloat32Array([1, 0.25]) 
	
	# Choix d'une cible aléatoire
	var target = target_array[randi() % target_array.size()] # Cible Alea
	# Rempli la variable avec dégats arme du character
	var dmg_done:int = attacker.weapon_damage 
	
	#Affiche Un message indiquant qui tape qui et les dégats
	print( 
	attacker.name, " attaque ", target.name, " ! ",
	attacker.name, " inflige ", attacker.weapon_damage, " dégâts...",
	)
	
	# Les PV de la cible vont etre changé dans la classe
	target.healthchange(dmg_done) 
	if target.isalive == false:
		target_array.erase(target) # Efface la cible du tableau

func def(p_character: Character):
	print(p_character.name, " Se défend")
	# Quand la variable isdefending est vrai le joueur recevra moitié moins de dégats.
	p_character.isdefending = true

func magie(p_character: Character):
	#DMG const contre targets
	#DMG augmente avec niveaux +1 par NIV
	pass

func popo(p_character: Character):
	#Rend X pv a target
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
