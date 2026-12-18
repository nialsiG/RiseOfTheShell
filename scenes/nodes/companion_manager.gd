extends Node
class_name CompanionManager

@export var spawn_time: float = 10.0

@onready var timer: Timer = $Timer

var spawn_rate: int

func _ready():
	SignalManager.StartGame.connect(OnStartGame)
	timer.timeout.connect(Spawn)
	SignalManager.GameOver.connect(OnGameOver)

func OnStartGame():
	spawn_rate = 1
	timer.start(spawn_time)
	Spawn(6)

func OnGameOver():
	timer.stop()

func Spawn(amount: int = spawn_rate):
	for i in amount:
		SignalManager.SpawnCompanion.emit()
