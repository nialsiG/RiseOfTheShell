extends Node2D
class_name DetectionComponent

@onready var detection_box_collision_shape_2d: CollisionShape2D = %DetectionBoxCollisionShape2D
@onready var state_machine: StateMachine = %StateMachine
@onready var move_component: MoveComponent = %MoveComponent

func Disable(boolean: bool = true):
	detection_box_collision_shape_2d.set_deferred("disabled", boolean)
	

func _on_detection_box_body_entered(body):
	if !move_component.weak_ref:
		return
	if !move_component.weak_ref.get_ref():
		return
	if body == move_component.current_target:
		print("target reached!")
		state_machine.TransitionToState("PredatorAttack")
