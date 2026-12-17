extends CharacterBody2D
class_name Predator

@onready var spine_component: SpineComponent = %SpineComponent
@onready var move_component: MoveComponent = %MoveComponent
@onready var attack_component: AttackComponent = %AttackComponent
@onready var state_machine: StateMachine = %StateMachine

@export var attack: int = 10

func _ready():
	if spine_component is SpineComponent:
		spine_component.SetSkin("Skin_A")
	attack_component.attack = attack
	SignalManager.GameOver.connect(OnGameOver)


func OnGameOver():
	state_machine.TransitionToState("PredatorSwim")
