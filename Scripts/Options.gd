extends Node2D


func _on_button_pressed():
	# todo: actual loading
	var err = get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
	if err:
		get_tree().quit(3)
