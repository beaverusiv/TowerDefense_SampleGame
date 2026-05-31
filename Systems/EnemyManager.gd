extends Node


func spawn_enemy() -> PathFollow3D:
	var packedScene = load("res://Scenes/EnemyEasy.tscn")
	if !packedScene:
		get_tree().quit(2)
		return
	var enemy: EnemyEasy = packedScene.instantiate()
	enemy.set_collision_layer_value(3, true)
	var path = PathFollow3D.new()
	path.use_model_front = true
	path.loop = false
	path.add_child(enemy)
	return path

func spawn_wave() -> void:
	pass
