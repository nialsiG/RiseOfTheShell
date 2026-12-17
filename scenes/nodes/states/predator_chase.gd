extends State
class_name PredatorChase

@onready var predator: Predator = $"../.."
@onready var move_component: MoveComponent = %MoveComponent
@onready var spine_component: SpineComponent = %SpineComponent

var timer: float = 0.0

func OnStateEnter():
	spine_component.PlaySwim()
	FindClosestPrey()
	move_component.target_reached.connect(OnTargetReached)

func OnStateExit():
	move_component.target_reached.disconnect(OnTargetReached)

func PhysicsUpdate(delta: float):
	if !move_component.CheckTarget():
		transition.emit("PredatorIdle")
		return
	move_component.SetTarget(move_component.current_target)
	move_component.Move(delta)
	timer += delta
	if timer > 1.0:
		FindClosestPrey()

func OnTargetReached(_target: Node2D):
	if move_component.CheckTarget():
		transition.emit("PredatorAttack")

func FindClosestPrey():
	var current_x = predator.global_position.x
	var preys = get_tree().get_nodes_in_group("preys")
	if preys.size() < 1:
		var player = get_tree().get_first_node_in_group("player")
		SetTarget(player)
		return
	var closest_dist: float = 99999999999.0
	var closest_prey: Node2D
	for prey in preys:
		var dist = pow(current_x - prey.global_position.x, 2)
		if dist < closest_dist:
			closest_dist = dist
			closest_prey = prey
	SetTarget(closest_prey)

func SetTarget(new_target: Node2D):
	move_component.SetTarget(new_target)
