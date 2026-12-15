extends State
class_name PredatorAttack

@onready var spine_component: SpineComponent = %SpineComponent
@onready var attack_component: AttackComponent = %AttackComponent
@onready var move_component: MoveComponent = %MoveComponent
@onready var predator: Predator = $"../.."

@export var attack_delay: float = 0.3
@export var attack_cooldown: float = 1.0

var timer: float = 0.0

func OnStateEnter():
	Attack()

func Distance(node_a: Node2D, node_b: Node2D):
	var position_a: Vector2 = node_a.global_position
	var position_b: Vector2 = node_b.global_position
	var vector = position_b - position_a
	return sqrt(vector.x ** 2 + vector.y **2)

func PhysicsUpdate(delta: float):
	if move_component.CheckTarget():
		move_component.SetTarget(move_component.current_target)
	move_component.Move(delta, false)

func Attack():
	spine_component.PlayBite()
	await get_tree().create_timer(attack_delay).timeout
	attack_component.Attack()
	await spine_component.animation_completed
	print("completed !", move_component.CheckTarget())
	if move_component.CheckTarget():
		transition.emit("PredatorChase")
	else:
		transition.emit("PredatorIdle")
