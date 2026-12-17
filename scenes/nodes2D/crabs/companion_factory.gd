extends Node2D
class_name CompanionFactory

const COMPANION = preload("uid://denrmvqp51h7c")

var spawn_positions: Array[Vector2]

func _ready():
	SignalManager.SpawnCompanion.connect(SpawnCompanion)
	SignalManager.GameOver.connect(OnGameOver)
	for child in get_children():
		if child is Marker2D:
			spawn_positions.append(child.global_position)

func SpawnCompanion():
	if spawn_positions.size() < 1:
		print("CompanionFactory: No spawn position available")
	var instance: Crab = COMPANION.instantiate()
	add_child(instance)
	instance.position = spawn_positions.pick_random() + Vector2(randf_range(-100.0, 100.0), 0.0)
	instance.Initiate()

func OnGameOver():
	for child in get_children():
		if child is Crab:
			queue_free()
