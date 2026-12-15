extends CharacterBody2D
class_name PlayerCharacter

@export var target_distance_threshold: float = 8.0
@export var speed_threshold: float = 300.0
@export var acceleration: float = 30.0
@export var deceleration: float = 50.0

@onready var animation_component: Node2D = %AnimationComponent
@onready var state_machine: StateMachine = %StateMachine

var destination: float
var is_moving: bool = false

func _ready():
	destination = global_position.x
	add_to_group("preys")


func _process(delta):
	# gravity
	if !is_on_floor() and velocity.y < speed_threshold:
		velocity += Vector2(0.0, 5.0)
	# movement
	if !is_moving:
		return
	if destination - global_position.x > target_distance_threshold:
		velocity += Vector2(acceleration, 0.0)
		if animation_component.scale.x < 0:
			animation_component.scale.x = 1
		if velocity.x >= speed_threshold:
			velocity.x = speed_threshold
	elif destination - global_position.x < -target_distance_threshold:
		velocity -= Vector2(acceleration, 0.0)
		if animation_component.scale.x > 0:
			animation_component.scale.x = -1
		if velocity.x <= -speed_threshold:
			velocity.x = -speed_threshold
	else:
		if velocity == Vector2.ZERO:
			is_moving = false
			state_machine.TransitionToState("PreyIdle")
			return
		if velocity.x > 0.0:
			velocity -= Vector2(deceleration, 0.0)
			if velocity.x < 0.0:
				velocity.x = 0.0
		elif velocity.x < 0.0:
			velocity += Vector2(deceleration, 0.0)
			if velocity.x > 0.0:
				velocity.x = 0.0

		return


func _physics_process(delta):
	if is_on_floor():
		var angle = get_floor_angle()
		rotation = angle * sign(get_floor_normal().x)
	move_and_slide()

func MoveTo(x: float):
	destination = x
	is_moving = true
	state_machine.TransitionToState("PreyMove")


func Hit(amount: int):
	pass


func _on_rally_area_2d_body_entered(body):
	if body is Companion:
		if !body.leader:
			body.leader = self
