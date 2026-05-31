extends Node3D


const SCROLL_SPEED = 10
const ZOOM_SPEED = 0.5
const ZOOM_MAX = 25
const ZOOM_MIN = 6


func _input(event):
	if event is InputEventMouseButton:
		if event.is_pressed():
			# zoom in
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				if $Camera3D.size < ZOOM_MAX:
					$Camera3D.size += ZOOM_SPEED
			# zoom out
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				if $Camera3D.size > ZOOM_MIN:
					$Camera3D.size -= ZOOM_SPEED

func _process(delta):
	#scroll (with keyboard)
	if Input.is_key_pressed(KEY_A):
		translate(Vector3(-SCROLL_SPEED * delta, 0, -SCROLL_SPEED * delta))
		
	if Input.is_key_pressed(KEY_D):
		translate(Vector3(SCROLL_SPEED * delta, 0, SCROLL_SPEED * delta))
		
	if Input.is_key_pressed(KEY_S):
		translate(Vector3(-SCROLL_SPEED * delta, 0, SCROLL_SPEED * delta))
		
	if Input.is_key_pressed(KEY_W):
		translate(Vector3(SCROLL_SPEED * delta, 0, -SCROLL_SPEED * delta))
