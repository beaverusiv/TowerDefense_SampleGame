extends State

@export var dying_state: State

func enter() -> void:
	super()
	print('walking')

func exit() -> void:
	super()
	print('stop walking')

func process_frame(_delta: float) -> State:
	if parent.hit_amount:
		parent.health -= parent.hit_amount
		parent.hit_amount = 0
		if parent.health <= 0:
			return dying_state
	return null
