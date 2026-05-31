extends TextureButton

@export var buttonText = 'Button Label'

@onready var label = $ButtonLabel


func _ready():
	label.text = buttonText
