class_name Player
var name: String
var health: int
var mana: int
var namesarray: Array[String] = ["Djidane", "Bibi", "Steiner", "Dagga"]
var healtharray: Array[int] = [100, 80, 120, 70]
var manaarray: Array[int] = [50, 150, 30, 120]
var weapon: String
var weapon_damage: int

var example_dict = {}

func _ready():
	import_resources_data()
	
func import_resources_data():
	var file = FileAccess.open("res://weaponlist.txt", FileAccess.READ)

	while !file.eof_reached():
		var data_set = Array(file.get_csv_line())
		example_dict[example_dict.size()] = data_set
	file.close()
	print (example_dict)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
