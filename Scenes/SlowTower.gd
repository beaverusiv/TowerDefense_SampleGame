extends Node3D

@onready var RangeIndicator = $RangeIndicator

func _on_static_body_3d_mouse_entered() -> void:
	RangeIndicator.show()


func _on_static_body_3d_mouse_exited() -> void:
	RangeIndicator.hide()
