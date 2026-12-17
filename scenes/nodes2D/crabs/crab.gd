extends CharacterBody2D
class_name Crab

@export var target_distance_threshold: float = 8.0

@export var acceleration: float = 30.0
@export var deceleration: float = 50.0
@export var max_life: int = 10
@export var move_speed: float = 100.0
@export var shell_fragments: int = 3

@onready var animation_component: Node2D = %AnimationComponent
@onready var spine_component: SpineComponent = %SpineComponent
@onready var state_machine: StateMachine = %StateMachine
@onready var healthbar: HealthBar = %Healthbar
@onready var crab_move_component: CrabMoveComponent = %CrabMoveComponent

var leader: CharacterBody2D
var current_life: int

signal MoveSignal(destination: float)
signal AttackSignal(target: Vector2)

func _ready():
	healthbar.Death.connect(OnDeath)

func Initiate():
	# Carried by shell resource
	spine_component.SetSkin("A")
	# ...max life
	
	# General
	add_to_group("preys")
	current_life = max_life
	healthbar.SetHealth(current_life, max_life)


func SetLeader(crab: Crab):
	leader = crab
	leader.AttackSignal.connect(Attack)
	leader.MoveSignal.connect(MoveTo)
	state_machine.TransitionToState("CrabIdle")


func MoveTo(x: float):
	crab_move_component.destination = x
	crab_move_component.is_moving = true
	state_machine.TransitionToState("CrabMove")
	if !leader:
		MoveSignal.emit(x)

func Attack(target: Vector2):
	if !leader:
		AttackSignal.emit(target)


func Hit(amount: int):
	healthbar.LoseHealth(amount)

func OnDeath():
	SignalManager.SpawnFragments.emit(shell_fragments, global_position)
	await get_tree().create_timer(0.2).timeout
	queue_free()
