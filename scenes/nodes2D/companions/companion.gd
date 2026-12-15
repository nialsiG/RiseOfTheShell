extends CharacterBody2D
class_name Companion

@export var target_distance_threshold: float = 8.0
@export var speed_threshold: float = 100.0
@export var acceleration: float = 30.0
@export var deceleration: float = 50.0

@onready var animation_component: Node2D = %AnimationComponent

var leader: CharacterBody2D

func Initiate():
	add_to_group("preys")

func _process(delta):
	if velocity.length_squared() > pow(speed_threshold, 2) :
		velocity = Vector2.ZERO
	
	# gravity
	if !is_on_floor() and velocity.y < speed_threshold:
		velocity += Vector2(0.0, 5.0)
	# movement
	if !leader:
		return
	
	if leader.global_position.x - global_position.x > target_distance_threshold:
		velocity += Vector2(acceleration, 0.0)
		if animation_component.scale.x < 0:
			animation_component.scale.x = 1
		if velocity.x >= speed_threshold:
			velocity.x = speed_threshold
	elif leader.global_position.x - global_position.x < -target_distance_threshold:
		velocity -= Vector2(acceleration, 0.0)
		if animation_component.scale.x > 0:
			animation_component.scale.x = -1
		if velocity.x <= -speed_threshold:
			velocity.x = -speed_threshold
	else:
		if velocity == Vector2.ZERO:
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

func Hit(amount: int):
	pass
