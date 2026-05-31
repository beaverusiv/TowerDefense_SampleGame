extends TowerState


@export var search_state: TowerState

const ARROW = preload("uid://b0pkkfhlh32pa")
const ENEMY_SHOOT_INTERVAL: int = 1000

var last_shot: int = 0


func process_physics(_delta: float) -> TowerState:
	if parent.state_machine.target and is_instance_valid(parent.state_machine.target) and parent.state_machine.target.is_inside_tree():
		# todo: remove hardcoded range
		if abs(parent.global_position.distance_to(parent.state_machine.target.global_position)) > 5:
			return search_state
		if Time.get_ticks_msec() - last_shot > ENEMY_SHOOT_INTERVAL:
			last_shot = Time.get_ticks_msec()
			var target_pos = get_intercept(parent.global_position, 25.0, parent.state_machine.target.global_position, parent.state_machine.target.velocity)
			attack(target_pos)
	else:
		return search_state
	return null

func attack(pos: Vector3):
	var arrow: Arrow = ARROW.instantiate()
	arrow.launcher_collision_exception = parent.get_child(0).get_child(0)
	add_child(arrow)
	arrow.transform = parent.global_transform
	arrow.look_at(pos)

func get_intercept(shooter_pos:Vector3,
					bullet_speed:float,
					target_position:Vector3,
					target_velocity2:Vector3) -> Vector3:
	var a:float = bullet_speed*bullet_speed - target_velocity2.dot(target_velocity2)
	var b:float = 2*target_velocity2.dot(target_position-shooter_pos)
	var c:float = (target_position-shooter_pos).dot(target_position-shooter_pos)
	# Protect against divide by zero and/or imaginary results
	# which occur when bullet speed is slower than target speed
	var time:float = 0.0
	if bullet_speed > target_velocity2.length():
		time = (b+sqrt(b*b+4*a*c)) / (2*a)
	return target_position+time*target_velocity2
