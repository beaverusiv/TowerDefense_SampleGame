extends RayCast3D

class_name Arrow

@export var speed := 50.0
@export var launcher_collision_exception: CollisionObject3D

@onready var remote_transform := RemoteTransform3D.new()

func _ready() -> void:
	if launcher_collision_exception:
		add_exception(launcher_collision_exception)

func _physics_process(delta: float) -> void:
	position += global_basis * Vector3.FORWARD * speed * delta
	target_position = Vector3.FORWARD * speed * delta
	force_raycast_update()
	if is_colliding():
		global_position = get_collision_point()
		var collider = get_collider()
		collider.add_child(remote_transform)
		if collider.has_method("get_hit"):
			collider.get_hit(10)
		remote_transform.global_transform = global_transform
		remote_transform.remote_path = remote_transform.get_path_to(self)
		remote_transform.tree_exited.connect(cleanup)
		set_physics_process(false)

func cleanup() -> void:
	queue_free()
