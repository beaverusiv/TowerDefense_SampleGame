extends Control


@onready var tooltip = $HBoxContainer/MarginContainer/BuildMenuTooltip
@onready var tooltipContainer = $HBoxContainer/MarginContainer
@onready var buildArrowTowerButton = $HBoxContainer/VBoxContainer/GridContainer/BuildArrowTowerButton
@onready var buildSlowTowerButton = $HBoxContainer/VBoxContainer/GridContainer/BuildSlowTowerButton


func _on_build_arrow_tower_button_mouse_entered() -> void:
	var tower = TowerManager.towers["Arrow"]
	set_tooltip_offset(buildArrowTowerButton)
	tooltip.set_tooltip(tower.name, tower.cost, tower.buildTime, tower.range, tower.desc)


func _on_build_arrow_tower_button_mouse_exited() -> void:
	tooltip.unset_tooltip()


func _on_build_slow_tower_button_mouse_entered() -> void:
	var tower = TowerManager.towers["Slow"]
	set_tooltip_offset(buildSlowTowerButton)
	tooltip.set_tooltip(tower.name, tower.cost, tower.buildTime, tower.range, tower.desc)


func _on_build_slow_tower_button_mouse_exited() -> void:
	tooltip.unset_tooltip()


func set_tooltip_offset(button: TextureButton) -> void:
	var offset = button.global_position.y - tooltipContainer.global_position.y
	tooltipContainer.add_theme_constant_override('margin_top', offset)


func _on_build_arrow_tower_button_pressed() -> void:
	EventBus.emit_signal("begin_tower_placeholder", "Arrow")


func _on_build_slow_tower_button_pressed() -> void:
	EventBus.emit_signal("begin_tower_placeholder", "Slow")
