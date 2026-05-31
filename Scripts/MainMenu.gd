extends Node2D


func _on_start_button_pressed():
	# todo: actual loading
	var err = get_tree().change_scene_to_file("res://Scenes/Root.tscn")
	if err:
		get_tree().quit(3)


func _on_options_button_pressed():
	# todo: actual loading
	var err = get_tree().change_scene_to_file("res://Scenes/Options.tscn")
	if err:
		get_tree().quit(3)


func _on_exit_button_pressed():
	get_tree().quit(0)
