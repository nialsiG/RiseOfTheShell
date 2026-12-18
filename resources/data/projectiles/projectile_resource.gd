@tool
extends Resource
class_name ProjectileResource

@export var type: Enums.projectiles:
	set(new):
		type = new
		changed.emit()

@export var speed: float:
	set(new):
		speed = new
		changed.emit()

@export var weight: float:
	set(new):
		weight = new
		changed.emit()

@export var longevity: float:
	set(new):
		longevity = new
		changed.emit()
		
@export var rate_per_second: float:
	set(new):
		rate_per_second = new
		changed.emit()

@export var sticking_time: float:
	set(new):
		sticking_time = new
		changed.emit()

@export var impact_damage: int:
	set(new):
		impact_damage = new
		changed.emit()
		
@export var damage_per_second: int:
	set(new):
		damage_per_second = new
		changed.emit()
