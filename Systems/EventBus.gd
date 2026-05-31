extends Node


@warning_ignore("unused_signal")
signal begin_tower_placeholder(tower: String)
@warning_ignore("unused_signal")
signal end_tower_placeholder()


func connect_signal(sig, node, fn):
	var err = connect(sig, Callable(node, fn))
	if err:
		get_tree().quit(4)
