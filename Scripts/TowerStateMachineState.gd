class_name TowerState
extends Node

# Hold a reference to the parent so that it can be controlled by the state
var parent: Node3D

func enter() -> void:
	pass

func exit() -> void:
	pass

func process_input(_event: InputEvent) -> TowerState:
	return null

func process_frame(_delta: float) -> TowerState:
	return null

func process_physics(_delta: float) -> TowerState:
	return null
