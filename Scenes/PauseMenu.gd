extends Control


func _on_exit_button_pressed():
	get_tree().paused = false
	# todo: actual loading
	var err = get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
	if err:
		get_tree().quit(3)


func _on_return_button_pressed():
	get_tree().paused = false
	self.visible = false
