extends Node2D
class_name ProjectileFactory

const PEBBLE = preload("uid://ch80nvhuor1i1")
const ROCK = preload("uid://b670px5paaikn")
const URCHIN = preload("uid://d3cn64d6uveil")

@export var speed_flat_modifier: float = 0.0
@export var weight_flat_modifier: float = 0.0
@export var longevity_flat_modifier: float = 0.0
@export var rate_per_second_flat_modifier: float = 0.0
@export var sticking_time_flat_modifier: float = 0.0
@export var impact_damage_flat_modifier: int = 0
@export var damage_per_second_flat_modifier: int = 0

@export var speed_percentage_modifier: float = 0.0
@export var weight_percentage_modifier: float = 0.0
@export var longevity_percentage_modifier: float = 0.0
@export var rate_per_second_percentage_modifier: float = 0.0
@export var sticking_time_percentage_modifier: float = 0.0
@export var impact_damage_percentage_modifier: float = 0.0
@export var damage_per_second_percentage_modifier: float = 0.0


func _ready():
	SignalManager.SpawnProjectile.connect(NewProjectile)

func NewProjectile(origin: Vector2, target: Vector2, resource: ProjectileResource):
	var instance: Projectile
	match resource.type:
		Enums.projectiles.PEBBLE:
			instance = PEBBLE.instantiate()
		Enums.projectiles.ROCK:
			instance = ROCK.instantiate()
		Enums.projectiles.URCHIN:
			instance = URCHIN.instantiate()
	add_child(instance)
	instance.speed = (resource.speed + speed_flat_modifier) * (1 + speed_percentage_modifier)
	instance.weight = (resource.weight + weight_flat_modifier) * (1 + weight_percentage_modifier)
	instance.longevity = (resource.longevity + longevity_flat_modifier) * (1 + longevity_percentage_modifier)
	instance.rate_per_second = (resource.rate_per_second + rate_per_second_flat_modifier) * (1 + rate_per_second_percentage_modifier)
	instance.sticking_time = (resource.sticking_time + sticking_time_flat_modifier) * (1 + sticking_time_percentage_modifier)
	instance.impact_damage = roundi((resource.impact_damage + impact_damage_flat_modifier) * (1 + impact_damage_percentage_modifier))
	instance.damage_per_second = roundi((resource.damage_per_second + damage_per_second_flat_modifier) * (1 + damage_per_second_percentage_modifier))
	instance.SetProjectile(origin + Vector2(0.0, - 20.0), resource)
	instance.LaunchProjectile(target)
