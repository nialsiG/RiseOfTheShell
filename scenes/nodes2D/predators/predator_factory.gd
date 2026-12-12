extends Node2D
class_name PredatorFactory

const PREDATOR = preload("uid://b3mk645kkn5lf")

func SpawnPredator():
	var instance: Predator = PREDATOR.instantiate()
	add_child(instance)
	instance.position = Vector2(randi_range(-1000.0, 1000.0), -200.0)
	
func _ready():
	SignalManager.SpawnPredator.connect(SpawnPredator)
