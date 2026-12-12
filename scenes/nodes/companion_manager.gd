extends Node
class_name CompanionManager

@export var spawn_time: float = 5.0

@onready var timer: Timer = $Timer

func _ready():
	timer.start(spawn_time)
	timer.timeout.connect(Spawn)

func Spawn():
	SignalManager.SpawnCompanion.emit()
