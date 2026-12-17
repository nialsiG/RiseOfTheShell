@tool
extends Control
class_name UpgradeMenu

const UPGRADE_BUTTON = preload("uid://cosu43df7p3hd")

@onready var upgrade_button_container: Container = %UpgradeButtonContainer

@export var upgrade_resources: Array[UpgradeResource]

var current_level: int
var current_upgrades: Dictionary[UpgradeResource, int]


func _ready():
	SignalManager.StartGame.connect(Reset)
	SignalManager.LevelUp.connect(OnLevelUp)
	SignalManager.SelectUpgrade.connect(OnUpgradeSelected)

func Reset():
	current_level = 0
	hide()
	for upgrade in upgrade_resources:
		current_upgrades[upgrade] = 0

func OnLevelUp():
	if upgrade_button_container.get_child_count() > 0:
		for child in upgrade_button_container.get_children():
			child.queue_free()
	current_level += 1
	for i in 2:
		var instance: UpgradeButton = UPGRADE_BUTTON.instantiate()
		upgrade_button_container.add_child(instance)
		#TODO: Generate upgrades according to level + previous choices
		if upgrade_resources.size() < 1:
			print("UpgradeMenu: No upgrade resrouce available")
			return
		instance.resource = upgrade_resources.pick_random()
	Show()

func OnUpgradeSelected(resource: UpgradeResource):
	current_upgrades[resource] = current_upgrades[resource] + 1
	print("UpgradeMenu: ", resource.upgrade, " = ", current_upgrades[resource])
	Hide()

func Hide():
	hide()

func Show():
	show()
