class_name Character
extends RefCounted


var ishero: bool
var isalive: bool = true
var isdefending: bool = false

var name: String
var health: int
var max_health: int
var mana: int
var max_mana: int
var position_vec2: Vector2
var node: Node

var weapon: String = "Rien"
var weapon_damage: int = 1

func _init(p_ishero:bool, p_name:String, p_max_health:int, p_max_mana:int, p_position_vec2:Vector2, p_node:Node):
	ishero = p_ishero
	name = p_name
	health = p_max_health
	max_health = p_max_health
	mana = p_max_mana
	max_mana = p_max_mana
	position_vec2 = p_position_vec2
	node = p_node

func get_status():
	print(
	"position_vec2 : ", position_vec2,
	"Status : \t", name,
	"\t health ", str(health), "/", str(max_health),
	"\t mana ", str(mana), "/", str(max_mana),
	"\t Arme '", weapon, "' \t Dégats = ", str(weapon_damage),
	)
	
func equip_weapon(p_weapon:String, p_weapon_damage:int):
	weapon = p_weapon
	weapon_damage = p_weapon_damage
	print(name, "\t : a équipé ", weapon, "!\t Infligera : ", str(weapon_damage), " Dégats !")
	
func healthchange(p_amount:int):
	var amount = p_amount
	health = health - amount
	# Update health avec clampi pour ne pas avoir de valeur négative ou dépasser les max_health
	health = clampi(health, 0, max_health)
	# Check mort
	if health == 0:
		dead ()
	else:
		print (name, " a encore ", health, "pv")

func manachange(p_amount:int):
	var amount = p_amount
	mana = mana - amount
	# Update mana avec clampi pour ne pas avoir de valeur négative ou dépasser les max_mana
	mana = clampi(mana, 0, max_mana)

func dead():
	isalive = false
	# rotate sprite
	print (name, " est mort RIP petite ange")
	
func rez():
	isalive = true
	print (name, " a été ramené à la vie !")
