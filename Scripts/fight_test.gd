extends Node2D

@export var hero_scene_1 : PackedScene
@export var hero_scene_2 : PackedScene
@export var hero_scene_3 : PackedScene
@export var hero_scene_4 : PackedScene

@export var enemy_scene_1 : PackedScene
@export var enemy_scene_2 : PackedScene
@export var enemy_scene_3 : PackedScene
@export var enemy_scene_4 : PackedScene

func _ready() -> void:
	print(hero_scene_1)
