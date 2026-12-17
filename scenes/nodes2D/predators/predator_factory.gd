extends Node2D
class_name PredatorFactory

const PREDATOR = preload("uid://b3mk645kkn5lf")

func SpawnPredator():
	var instance: Predator = PREDATOR.instantiate()
	add_child(instance)
	instance.position = Vector2(0.0, -1000.0)
	
func _ready():
	SignalManager.StartGame.connect(RemoveAllPredators)
	SignalManager.SpawnPredator.connect(SpawnPredator)

func RemoveAllPredators():
	for child in get_children():
		if child is Predator:
			queue_free()
