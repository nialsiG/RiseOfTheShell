extends Node2D
class_name CrabMoveComponent

var is_moving: bool = false
var destination: float
var crab: Crab

@onready var animation_component: Node2D = %AnimationComponent
@onready var state_machine: StateMachine = %StateMachine

func _ready():
	crab = $".."

func _process(_delta):
	if crab.velocity.length_squared() > pow(crab.move_speed, 3) :
		crab.velocity = Vector2.ZERO
	# gravity
	if !crab.is_on_floor():
		crab.velocity += Vector2(0.0, 9.9)
	
	# movement
	if !is_moving:
		return
		
	if destination - global_position.x > crab.target_distance_threshold:
		if animation_component.scale.x < 0:
			animation_component.scale.x = 1
		if crab.velocity.x >= crab.move_speed:
			crab.velocity.x = crab.move_speed
		else:
			crab.velocity += Vector2(crab.acceleration, 0.0)
	elif destination - global_position.x < -crab.target_distance_threshold:
		if animation_component.scale.x > 0:
			animation_component.scale.x = -1
		if crab.velocity.x <= -crab.move_speed:
			crab.velocity.x = -crab.move_speed
		else:
			crab.velocity -= Vector2(crab.acceleration, 0.0)
	else:
		if crab.velocity == Vector2.ZERO:
			is_moving = false
			state_machine.TransitionToState("CrabIdle")
			return
		if crab.velocity.x > 0.0:
			crab.velocity -= Vector2(crab.move_speed * 0.5, 0.0)
			if crab.velocity.x < 0.0:
				crab.velocity.x = 0.0
		elif crab.velocity.x < 0.0:
			crab.velocity += Vector2(crab.move_speed * 0.5, 0.0)
			if crab.velocity.x > 0.0:
				crab.velocity.x = 0.0
		return


func _physics_process(_delta):
	if crab.is_on_floor():
		var angle = crab.get_floor_angle()
		crab.rotation = angle * sign(crab.get_floor_normal().x)
	crab.move_and_slide()
