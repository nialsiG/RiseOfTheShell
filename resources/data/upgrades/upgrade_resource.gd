@tool
extends Resource
class_name UpgradeResource

@export var upgrade: String:
	set(new):
		upgrade = new
		changed.emit()

@export var texture: Texture2D:
	set(new):
		texture = new
		changed.emit()

@export var skin: String = "":
	set(new):
		skin = new
		changed.emit()
