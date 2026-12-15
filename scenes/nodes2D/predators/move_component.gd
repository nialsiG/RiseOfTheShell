extends Node2D
class_name MoveComponent

@export var movable_character: CharacterBody2D
@export var move_speed: float = 500.0

# Nodes
@onready var collision_polygon_2d: CollisionPolygon2D = %CollisionPolygon2D
@onready var animation_component: SpineComponent = %SpineComponent
@onready var navigation_agent: NavigationAgent2D = %NavigationAgent2D

# Runtime variables
var is_moving: bool
var time_speed: float = 1.0
var turn_speed: float = 3.0

signal target_reached(target: Node2D)
signal target_position_reached

var current_reach: float = 10.0
var current_target: Node2D = null
var weak_ref: WeakRef = null
var offset: Vector2

#region Initialize
#endregion


#region Move
func Move(delta: float, pivot: bool = true):
	if !is_moving:
		return
	# Calculate direction from the move component (the head):
	var next_path_position: Vector2 = navigation_agent.get_next_path_position()
	var direction: Vector2 = movable_character.global_position.direction_to(next_path_position)  
	# ...rotate the body
	if direction.length_squared() > 0.0:
		SmoothRotateToDirection(direction.normalized(), delta, pivot)
	# ...move the body
	movable_character.velocity = direction * move_speed * time_speed
	movable_character.move_and_slide()
	# ...and check distance from head to target
	CheckDistance(navigation_agent.target_position)

func SmoothRotateToDirection(direction: Vector2, delta: float, pivot: bool):
	var target_angle = direction.angle() + PI
	animation_component.global_rotation = lerp_angle(animation_component.global_rotation, target_angle, turn_speed * delta)
	collision_polygon_2d.global_rotation = lerp_angle(collision_polygon_2d.global_rotation, target_angle, turn_speed * delta)
	# Flip the visuals
	if direction.x > 0.1 and pivot:
		animation_component.scale.y = - 1.0
		collision_polygon_2d.scale.y = - 1.0
	elif direction.x < 0.1 and pivot:
		animation_component.scale.y = 1.0
		collision_polygon_2d.scale.y = 1.0

#func UpdateTimeSpeed(speed: float):
	#time_speed = speed

func Stop():
	movable_character.velocity = Vector2.ZERO
	is_moving = false
#endregion


#region Get
func GetSpeed():
	return sqrt(movable_character.velocity.x ** 2 + movable_character.velocity.y ** 2)

func GetVelocity():
	return movable_character.velocity
#endregion


#region Set
func SetTarget(target: Node2D, reach: float = 10.0):
	current_reach = reach
	current_target = target
	# a weakref to check if object has been removed
	weak_ref = weakref(target)
	navigation_agent.target_position = target.global_position
	#print("target: ",target.global_position)
	is_moving = true

func SetTargetPosition(target: Vector2, reach: float = 10.0):
	current_reach = reach
	current_target = null
	weak_ref = null
	navigation_agent.target_position = target
	#print("target position: ", target)
	is_moving = true

func ResetAnimation():
	var direction: Vector2
	var target_angle: float = 0.0
	if animation_component.scale.y == 1.0:
		direction = Vector2.LEFT
	elif animation_component.scale.y == -1.0:
		direction = Vector2.RIGHT
	target_angle = direction.angle() + PI
	animation_component.global_rotation = target_angle
	collision_polygon_2d.global_rotation = target_angle
#endregion


#region Check
func CheckTarget() -> bool:
	if current_target != null:
		if !weak_ref:
			print("false...")
			return false
		if (!weak_ref.get_ref()):
			print("false 2...")
			return false
		else:
			print("true...")
			return true
	else:
		return false

func CheckDistance(target: Vector2):
	# check if object has been erased
	if current_target != null:
		if !weak_ref:
			return
		if (!weak_ref.get_ref()):
			target_reached.emit(current_target)
			return 
	# check distance to target
	if navigation_agent.is_navigation_finished():
		if current_target == null:
			is_moving = false
			target_position_reached.emit()
		else:
			is_moving = false
			target_reached.emit(current_target)
		return
#endregion
