extends Node3D


@onready var map = $GridMap
@onready var towers = $Towers
@onready var enemies = $Path3D
@onready var timer = $SpawnTimer


const ENEMY_SPAWN_COUNT = 2


var tower = null
var placeholder: Node3D = null
var spawn_count = 0
var started_spawn = false
var life = 1


func _ready():
	EventBus.connect_signal("begin_tower_placeholder", self, "_on_begin_tower_placeholder")
	timer.start()

func _process(delta):
	if spawn_count == 0 and started_spawn:
		$StageSuccess.visible = true
	if life == 0:
		$StageFailure.visible = true
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().paused = not get_tree().paused
		$PauseMenu.visible = not $PauseMenu.visible
		return
	if enemies.get_children().size() > 0 && !get_tree().paused:
		for child in enemies.get_children():
			# idk why this is 91, maybe because it doesn't form a loop?
			if child.progress > 91:
				enemies.remove_child(child)
				child.queue_free()
				life = life - 1
			else:
				child.progress += delta * 4

func _input(_event: InputEvent) -> void:
	if (Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)) && placeholder:
		var raycasted_result = get_click_position()
		if raycasted_result && raycasted_result.collider == map:
			var cell = map.local_to_map(Vector3(raycasted_result.position.x, 0, raycasted_result.position.z))
			var cell_pos = map.map_to_local(Vector3i(cell.x, cell.y, cell.z))
			if (map.get_cell_item(Vector3i(cell.x, cell.y, cell.z)) == 0):
				towers.remove_child(placeholder)
				var newTower = TowerManager.create_tower(tower.id, cell_pos)
				towers.add_child(newTower)
				newTower.set_physics_process(true)
				tower = null
				placeholder = null

func _physics_process(_delta: float) -> void:
	if placeholder && !get_tree().paused:
		var raycasted_result = get_click_position()
		if raycasted_result:
			var cell = map.local_to_map(Vector3(raycasted_result.position.x, 0, raycasted_result.position.z))
			var cell_pos = map.map_to_local(Vector3i(cell.x, cell.y, cell.z))
			placeholder.transform.origin = Vector3(cell_pos.x, -0.9, cell_pos.z)
			if raycasted_result.collider != map:
				placeholder.get_child(0).material_override.set("shader_parameter/color", Color(0.753, 0.102, 0.11, 0.565))
			else:
				if (map.get_cell_item(Vector3i(cell.x, cell.y, cell.z)) != 0):
					placeholder.get_child(0).material_override.set("shader_parameter/color", Color(0.753, 0.102, 0.11, 0.565))
				else:
					placeholder.get_child(0).material_override.set("shader_parameter/color", Color(0.208, 0.898, 0.141, 0.329))
			var rangeIndicator: PlaneMesh = placeholder.get_child(1).mesh
			rangeIndicator.size = Vector2(tower.range, tower.range)
			placeholder.visible = true


func _on_begin_tower_placeholder(towerId: String) -> void:
	if placeholder:
		towers.remove_child(placeholder)
	placeholder = TowerManager.create_placeholder_tower(towerId)
	placeholder.visible = false
	tower = TowerManager.towers[towerId]
	towers.add_child(placeholder)

func get_click_position() -> Dictionary:
	var mouse_pos = get_viewport().get_mouse_position()
	var camera = get_viewport().get_camera_3d()
	
	var ray_from = camera.project_ray_origin(mouse_pos)
	var ray_to = ray_from + camera.project_ray_normal(mouse_pos) * 1000.0
	var exclude = []
	if placeholder:
		exclude.append(placeholder.get_child(0).get_child(0))
	var ray_param = PhysicsRayQueryParameters3D.create(ray_from, ray_to, 0xFFFFFFFF, exclude)
	
	return camera.get_world_3d().get_direct_space_state().intersect_ray(ray_param)


func _on_spawn_timer_timeout() -> void:
	started_spawn = true
	enemies.add_child(EnemyManager.spawn_enemy())
	spawn_count = spawn_count + 1
	if spawn_count < ENEMY_SPAWN_COUNT:
		timer.start()
