class_name Character
extends RefCounted

var isplayer: bool
var name: String
var hp: int
var max_hp: int
var mana: int
var max_mana: int
var weapon: String
var weapon_damage: int
var received_damage: int
var received_healing: int

func _ready():
	max_hp = 100
	hp = max_hp
	
func healthchange():
	# DMG
	received_damage = 1
	hp = 10
	hp received_damage = hp
	# if 0 or less => dead
	hp <= 0
	dead
	hp.received_healing = hp
	#check ne pas dépasser max health

func manachange():
	received_damage = 1
	#Regen Mana chaque tour ?
	mp.received_damage = mp
	mp.received_healing = mp

func dead()
