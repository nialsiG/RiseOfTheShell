extends Node2D
class_name AttackComponent

@onready var parent = $".."
@onready var hurt_box_collision_shape_2d: CollisionShape2D = %HurtBoxCollisionShape2D

@export var attack: int = 50
@export var attack_duration: float = 1.0

var attack_range: float

func _ready():
	attack_range = hurt_box_collision_shape_2d.shape.radius
	hurt_box_collision_shape_2d.disabled = true

func Attack():
	hurt_box_collision_shape_2d.disabled = false
	await get_tree().create_timer(attack_duration).timeout
	hurt_box_collision_shape_2d.disabled = true

func _on_hurt_box_body_entered(body):
	if body is Companion:
		body.Hit(attack)
