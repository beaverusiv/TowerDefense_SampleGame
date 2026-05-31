extends CharacterBody3D

class_name EnemyEasy


@onready var state_machine = $StateMachine

const MAX_HEALTH := 100

var health := 100
var hit_amount := 0


func _process(delta: float) -> void:
	$Sprite3D/SubViewport/TextureProgressBar.value = health
	state_machine.process_frame(delta)

func _ready() -> void:
	$Sprite3D.texture = $Sprite3D/SubViewport.get_texture()
	$Sprite3D/SubViewport/TextureProgressBar.max_value = MAX_HEALTH
	$Sprite3D/SubViewport/TextureProgressBar.value = health
	# Initialize the state machine, passing a reference of the player to the states,
	# that way they can move and react accordingly
	state_machine.init(self)

func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)

func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)

func get_hit(amount: int) -> void:
	hit_amount = amount
