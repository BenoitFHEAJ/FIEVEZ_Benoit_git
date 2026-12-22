class_name Character
extends RefCounted

var isplayer: bool
var isdead: bool
var name: String 
var hp: int
var max_hp: int
var mana: int
var max_mana: int
var weapon: String = "Rien"
var weapon_damage: int = 1
var received_damage: int
var received_healing: int

func _init(isplayer:bool, name:String, max_hp:int, max_mana:int):
	hp = max_hp
	mana = max_mana
	#print(name," créer ! PV = ", str(hp), ", MP = ", str(mana))
	print(
	" HP ", str(hp), "/", str(max_hp),
	" MP ", str(mana), "/", str(max_mana),
	" Arme ", weapon, " Dégats = ", str(weapon_damage)
	)

#func get_status():
	#print(
	#" HP : ", str(hp), "/", str(max_hp),
	#" MP : ", str(mana), "/", str(max_mana),
	#" Arme : ", weapon, " : ", str(weapon_damage)
	#)
	
func equip_weapon(weapon:String, weapon_damage:int):
	print("A équipé ", weapon, " ! Infligera : ", str(weapon_damage), " Dégats !")
	
static func healthchange(amount:int) -> void:
	pass
	# DMG
	# if 0 or less => dead
	# Check ne pas dépasser max health

static func manachange():
	pass
	#Regen Mana chaque tour ?

func dead():
	pass
