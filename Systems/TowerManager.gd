extends Node


const towers = {
	"Arrow": {
		"id": "Arrow",
		"name": "Arrow Tower",
		"desc": "Basic tower, fires a single arrow at a time towards a single enemy.",
		"load": "res://Scenes/ArrowTower.tscn",
		"range": 10,
		"cost": 2,
		"buildTime": 5
	},
	"Slow": {
		"id": "Slow",
		"name": "Slow Tower",
		"desc": "Basic tower, emits a slowing aura around it, slowing enemy movement.",
		"load": "res://Scenes/SlowTower.tscn",
		"range": 5,
		"cost": 20,
		"buildTime": 8
	}
}


func load_tower_scene(towerId: String):
	if !towers[towerId]:
		get_tree().quit(2)
		return
	var packedScene = load(towers[towerId].load)
	if !packedScene:
		get_tree().quit(2)
		return
	return packedScene.instantiate()

func create_placeholder_tower(towerId: String):
	var placeholderTower: Node3D = load_tower_scene(towerId)
	placeholderTower.get_child(0).material_override = ShaderMaterial.new()
	placeholderTower.get_child(0).material_override.shader = load("res://Assets/Placeholder.gdshader")
	placeholderTower.set_physics_process(false)
	placeholderTower.is_placeholder = true
	return placeholderTower

func create_tower(towerId: String, pos: Vector3):
	var newTower = load_tower_scene(towerId)
	newTower.get_child(1).visible = true
	newTower.transform.origin = Vector3(pos.x, -0.9, pos.z)
	return newTower
