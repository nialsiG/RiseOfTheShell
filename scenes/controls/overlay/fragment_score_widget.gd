extends Control
class_name FragmentScoreWidget

@onready var fragment_score_label: Label = %FragmentScoreLabel

@export var initial_next_score: int = 10

var current_score: int
var next_score: int

func _ready():
	SignalManager.StartGame.connect(Reset)
	SignalManager.AddFragments.connect(AddFragments)
	SignalManager.SelectUpgrade.connect(OnUpgradeSelection)

func Reset():
	current_score = 0
	next_score = initial_next_score
	UpdateScore()

func UpdateScore():
	fragment_score_label.text = str(current_score, "/", next_score)

func AddFragments(amount: int):
	current_score += amount
	if current_score < 0:
		current_score = 0
	elif current_score >= next_score:
		SignalManager.LevelUp.emit()
		return
	UpdateScore()

func OnUpgradeSelection(_resource: UpgradeResource):
	AddFragments(- next_score)
	next_score = floori(next_score * 1.5)
	UpdateScore()
