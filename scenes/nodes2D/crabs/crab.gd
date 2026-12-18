extends CharacterBody2D
class_name Crab

@export var target_distance_threshold: float = 8.0
@export var is_leader: bool

@export var acceleration: float = 30.0
@export var deceleration: float = 50.0
@export var max_life: int = 10
@export var move_speed: float = 100.0
@export var shell_fragments: int = 3
@export var invincible_time: float = 1.0
@export var projectile_resource: ProjectileResource

@onready var animation_component: Node2D = %AnimationComponent
@onready var spine_component: SpineComponent = %SpineComponent
@onready var state_machine: StateMachine = %StateMachine
@onready var healthbar: HealthBar = %Healthbar
@onready var crab_move_component: CrabMoveComponent = %CrabMoveComponent
@onready var animation_player: AnimationPlayer = %AnimationPlayer

var leader: CharacterBody2D
var current_life: int
var is_invincible: bool = false
var can_shoot: bool = false

signal MoveSignal(destination: float)
signal AttackSignal(target: Vector2)
signal DeathSignal

func _ready():
	healthbar.Death.connect(OnDeath)
	SignalManager.SelectUpgrade.connect(OnSelectUpgrade)

func Initiate():
	# Carried by shell resource
	spine_component.SetSkin("A")
	# ...max life
	current_life = max_life
	healthbar.SetHealth(current_life, max_life)
	if !is_leader:
		healthbar.hide()
	else:
		healthbar.show()
		can_shoot = true
		add_to_group("player")

func SetLeader(crab: Crab):
	leader = crab
	leader.AttackSignal.connect(Attack)
	leader.MoveSignal.connect(MoveTo)
	# activate
	add_to_group("preys")
	state_machine.TransitionToState("CrabIdle")
	can_shoot = true

func OnSelectUpgrade(resource: UpgradeResource):
	spine_component.SetSkin(resource.skin)

func MoveTo(x: float):
	crab_move_component.destination = x
	crab_move_component.is_moving = true
	state_machine.TransitionToState("CrabMove")
	if is_leader:
		MoveSignal.emit(x)

func Attack(target: Vector2):
	if !can_shoot:
		return
	print("attack!")
	if is_leader:
		AttackSignal.emit(target)
	SignalManager.SpawnProjectile.emit(global_position, get_global_mouse_position(), projectile_resource)
	can_shoot = false
	#await projectile_resource.rate
	await get_tree().create_timer(0.7).timeout
	can_shoot = true


func Hit(amount: int):
	if is_invincible:
		return
	# juice
	if is_leader:
		SignalManager.CamShake.emit()
		SoundManager.PlaySound(Enums.sound_effects.HIT)
	# health
	if !healthbar.visible:
		healthbar.show()
	healthbar.LoseHealth(amount)
	# invincibility
	is_invincible = true
	animation_player.play("on_invincible")
	await get_tree().create_timer(invincible_time).timeout
	is_invincible = false
	animation_player.stop()
	animation_component.show()

func OnDeath():
	DeathSignal.emit()
	if is_leader:
		hide()
	else:
		SignalManager.SpawnFragments.emit(shell_fragments, global_position.x)
		await get_tree().create_timer(0.2).timeout
		queue_free()
