extends Node
class_name PredatorManager

@export var spawn_time: float = 10.0

@onready var timer: Timer = $Timer

func _ready():
	#timer.start(spawn_time)
	timer.timeout.connect(Spawn)

func Spawn():
	SignalManager.SpawnPredator.emit()
