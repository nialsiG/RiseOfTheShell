extends Node2D
class_name CompanionFactory

const COMPANION = preload("uid://b7vb21akx2yeg")

func SpawnCompanion():
	var instance: Companion = COMPANION.instantiate()
	add_child(instance)
	instance.position = Vector2(randi_range(-100.0, 100.0), 0.0)
	instance.Initiate()
	
func _ready():
	SignalManager.SpawnCompanion.connect(SpawnCompanion)
