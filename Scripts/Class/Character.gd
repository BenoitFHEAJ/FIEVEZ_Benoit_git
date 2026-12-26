class_name Character
extends RefCounted

var isplayer: bool
var isalive: bool = true
var isdefending: bool = false
var pos_vec2: Vector2
var name: String 
var hp: int
var max_hp: int
var mp: int
var max_mp: int
var weapon: String = "Rien"
var weapon_damage: int = 1

func _init(p_isplayer:bool,p_pos_vec2:Vector2, p_name:String, p_max_hp:int, p_max_mp:int):
	isplayer = p_isplayer
	pos_vec2 = p_pos_vec2
	name = p_name
	hp = p_max_hp
	max_hp = p_max_hp
	mp = p_max_mp
	max_mp = p_max_mp

func get_status():
	print(
	"pos_vec2", pos_vec2,
	"Status : \t", name,
	"\t HP ", str(hp), "/", str(max_hp),
	"\t MP ", str(mp), "/", str(max_mp),
	"\t Arme '", weapon, "' \t Dégats = ", str(weapon_damage),
	)
	
func equip_weapon(p_weapon:String, p_weapon_damage:int):
	weapon = p_weapon
	weapon_damage = p_weapon_damage
	print(name, "\t : a équipé ", weapon, "!\t Infligera : ", str(weapon_damage), " Dégats !")
	
func healthchange(p_amount:int):
	var amount = p_amount
	hp = hp - amount
	# Update HP avec clampi pour ne pas avoir de valeur négative ou dépasser les max_hp
	hp = clampi(hp, 0, max_hp)
	# Check mort
	if hp == 0:
		dead ()
	else:
		print (name, " a encore ", hp, "pv")

func manachange(p_amount:int):
	var amount = p_amount
	mp = mp - amount
	# Update mp avec clampi pour ne pas avoir de valeur négative ou dépasser les max_mp
	mp = clampi(mp, 0, max_mp)

func dead():
	isalive = false
	print (name, " est mort RIP petite ange")
	
func rez():
	isalive = true
	print (name, " a été ramené à la vie !")
