extends Area2D
class_name Projectile

@export var speed: float = 600.0
@export var weight: float = 1.0
@export var longevity: float = 2.0
@export var rate_per_second: float = 1.5
@export var sticking_time: float = 0.0
@export var impact_damage: int = 1
@export var damage_per_second: int = 0
@export var rotation_speed: float = 1.0

@onready var sprite_2d: Sprite2D = %Sprite2D

enum state {
	PREPARED,
	SHOT,
	STUCK
}

var projectile_resource: ProjectileResource
var current_state: state
var current_target: Predator = null
var weak_ref: WeakRef = null
var direction: Vector2
var impact_distance_from_target: Vector2
var timer: float = 0.0


func _physics_process(delta):
	match current_state:
		state.PREPARED:
			return
		state.SHOT:
			sprite_2d.rotate(delta * rotation_speed)
			global_position += direction * delta * speed
			# gravity
			direction += Vector2.DOWN * delta * weight
			# longevity
			timer += delta
			if timer > longevity:
				queue_free()
		state.STUCK:
			if !CheckTarget():
				queue_free()
			else:
				global_position = current_target.global_position + impact_distance_from_target
				timer += delta
				if timer >= 1.0:
					current_target.OnHit(damage_per_second)
					timer = 0.0
				sticking_time -= delta
				if sticking_time <= 0.0:
					queue_free()

func SetProjectile(origin: Vector2, resource: ProjectileResource):
	current_state = state.PREPARED
	global_position = origin
	projectile_resource = resource

func LaunchProjectile(target: Vector2):
	direction = (target - global_position).normalized()
	current_state = state.SHOT

func CheckTarget() -> bool:
	if current_target != null:
		if !weak_ref:
			return false
		if (!weak_ref.get_ref()):
			return false
		else:
			return true
	else:
		return false

func _on_body_entered(body):
	if body is Predator:
		body.OnHit(impact_damage)
		if projectile_resource.sticking_time > 0.0:
			current_state = state.STUCK
			current_target = body
			# a weakref to check if object has been removed
			weak_ref = weakref(body)
			impact_distance_from_target = global_position - body.global_position
			return
	queue_free()
