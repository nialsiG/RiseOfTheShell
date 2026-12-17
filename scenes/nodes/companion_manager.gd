extends Node
class_name CompanionManager

@export var spawn_time: float = 30.0

@onready var timer: Timer = $Timer

var spawn_rate: int

func _ready():
	SignalManager.StartGame.connect(OnStartGame)

func OnStartGame():
	spawn_rate = 1
	timer.start(spawn_time)
	timer.timeout.connect(Spawn.bind(spawn_rate))
	Spawn(200)

func Spawn(amount: int):
	for i in amount:
		SignalManager.SpawnCompanion.emit()
