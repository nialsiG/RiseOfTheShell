extends Node
class_name PredatorManager

@export var spawn_time: float = 10.0

@onready var timer: Timer = $Timer

var spawn_rate: int


func _ready():
	SignalManager.StartGame.connect(Initiate)

func Initiate():
	spawn_rate = 1
	timer.start(spawn_time)
	timer.timeout.connect(Spawn.bind(spawn_rate))
	Spawn(30)

func Spawn(amount: int):
	for i in amount:
		SignalManager.SpawnPredator.emit()
