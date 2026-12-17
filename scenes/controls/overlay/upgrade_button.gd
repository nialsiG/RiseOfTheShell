@tool
extends Button
class_name UpgradeButton

@onready var upgrade_texture_rect: TextureRect = %UpgradeTextureRect
@onready var upgrade_name_label: Label = $MarginContainer/VBoxContainer/UpgradeNameLabel

@export var resource: UpgradeResource:
	set(new):
		resource = new
		Update()

func Update():
	if !upgrade_name_label or !upgrade_texture_rect:
		return
	upgrade_name_label.text = resource.upgrade
	upgrade_texture_rect.texture = resource.texture

func _on_pressed():
	SignalManager.SelectUpgrade.emit(resource)
	SoundManager.PlaySound(Enums.sound_effects.CLICK)

func _on_mouse_entered():
	SoundManager.PlaySound(Enums.sound_effects.HOVER)
