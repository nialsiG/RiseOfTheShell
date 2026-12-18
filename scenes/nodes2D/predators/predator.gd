extends CharacterBody2D
class_name Predator

@onready var spine_component: SpineComponent = %SpineComponent
@onready var move_component: MoveComponent = %MoveComponent
@onready var attack_component: AttackComponent = %AttackComponent
@onready var state_machine: StateMachine = %StateMachine
@onready var health_bar: HealthBar = %HealthBar

@export var attack: int = 10
@export var reward: int = 20
@export var health: int = 30

func _ready():
	if spine_component is SpineComponent:
		spine_component.SetSkin("Skin_A")
	attack_component.attack = attack
	SignalManager.GameOver.connect(OnGameOver)
	health_bar.Death.connect(OnDeath)
	health_bar.SetHealth(health, health)

func OnHit(amount: int):
	health_bar.LoseHealth(amount)

func OnDeath():
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(self, "modulate", Color.DARK_RED, 0.5)
	await tween.finished
	SignalManager.SpawnFragments.emit(reward, global_position.x)
	queue_free()

func OnGameOver():
	state_machine.TransitionToState("PredatorSwim")
