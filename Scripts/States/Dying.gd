extends State

func enter() -> void:
	super()
	print('dying')
	get_parent().get_parent().get_parent().get_parent().get_parent().spawn_count = get_parent().get_parent().get_parent().get_parent().get_parent().spawn_count - 1
	get_parent().get_parent().get_parent().remove_child(parent)
	queue_free()

func exit() -> void:
	super()
	print('stop dying')
