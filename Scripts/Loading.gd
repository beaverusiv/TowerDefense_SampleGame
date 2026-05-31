extends Node2D

var readyToLoad = false


func _ready():
	readyToLoad = true

func _process(_delta: float) -> void:
	if readyToLoad:
		# todo: actual loading
		var err = get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
		if err:
			get_tree().quit(3)
