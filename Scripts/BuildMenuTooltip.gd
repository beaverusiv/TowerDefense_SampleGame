extends PanelContainer


@onready var TowerName = $MarginContainer/VBoxContainer/TowerNameLabel
@onready var TowerCost = $MarginContainer/VBoxContainer/TowerCostLabel
@onready var TowerBuildTime = $MarginContainer/VBoxContainer/TowerBuildTimeLabel
@onready var TowerRange = $MarginContainer/VBoxContainer/TowerRangeLabel
@onready var TowerDesc = $MarginContainer/VBoxContainer/TowerDescriptionLabel


const COST_LABEL_FORMAT_STRING = '%s gold'
const TIME_LABEL_FORMAT_STRING = '%s seconds'
const RANGE_LABEL_FORMAT_STRING = '%s metres'


func set_tooltip(towerName, cost, time, towerRange, desc) -> void:
	TowerName.text = towerName
	TowerCost.set_text(COST_LABEL_FORMAT_STRING % cost)
	TowerBuildTime.set_text(TIME_LABEL_FORMAT_STRING % time)
	TowerRange.set_text(RANGE_LABEL_FORMAT_STRING % towerRange)
	TowerDesc.text = desc
	set_visible(true)

func unset_tooltip() -> void:
	set_visible(false)
