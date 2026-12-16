extends Node2D

func _ready():
	import_resources_data()

var rows = []

func import_resources_data():
	var file = FileAccess.open("res://weaponlist.txt", FileAccess.READ)

	while file.get_position() < file.get_length():
		rows.append(file.get_csv_line())
	file.close()
	print(rows)
