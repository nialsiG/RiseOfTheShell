extends CharacterBody2D
class_name Predator

@onready var spine_component: SpineComponent = %SpineComponent
@onready var move_component: MoveComponent = %MoveComponent
@onready var timer: Timer = %Timer

func _ready():
	if spine_component is SpineComponent:
		spine_component.PlayIdle()
		spine_component.SetSkin("Skin_A")
	timer.start(3.0)
	timer.timeout.connect(OnTimeOut)

func OnTimeOut():
	move_component.SetTargetPosition(global_position + Vector2((randi_range(-1, 1) * randf_range(500.0, 1000.0)), randf_range(-30.0, 30.0)))
