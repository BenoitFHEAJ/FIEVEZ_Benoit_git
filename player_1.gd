extends HBoxContainer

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
