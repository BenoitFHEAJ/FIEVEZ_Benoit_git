class_name Character
extends RefCounted

var isplayer: bool
@export isplayer
var isdead: bool
@export isdead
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
	# if 0 or less => dead
	# Check ne pas dépasser max health

func manachange():
	#Regen Mana chaque tour ?

func dead()
