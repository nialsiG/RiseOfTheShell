extends Node2D
class_name CompanionFactory

const COMPANION = preload("uid://denrmvqp51h7c")

func _ready():
	SignalManager.SpawnCompanion.connect(SpawnCompanion)

func SpawnCompanion():
	var instance: Crab = COMPANION.instantiate()
	add_child(instance)
	instance.position = Vector2(randi_range(-100.0, 100.0), 0.0)
	instance.Initiate()
