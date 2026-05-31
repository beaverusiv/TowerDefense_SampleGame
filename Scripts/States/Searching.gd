extends TowerState

@export var firing_state: TowerState

const ENEMY_DETECT_INTERVAL: int = 200

var last_check: int = 0


func process_physics(_delta: float) -> TowerState:
	if Time.get_ticks_msec() - last_check > ENEMY_DETECT_INTERVAL:
		last_check = Time.get_ticks_msec()
		var target = detect_target()
		if target:
			parent.state_machine.target = target
			return firing_state
	return null

func detect_target() -> CharacterBody3D:
	parent.state_machine.collision_detector.force_shapecast_update()
	if parent.state_machine.collision_detector.get_collision_count() > 0:
		var collider = parent.state_machine.collision_detector.get_collider(0)
		return collider.shape_owner_get_owner(parent.state_machine.collision_detector.get_collider_shape(0)).get_parent()
	return null
