extends Node2D
class_name CameraController

@export var shake_strength: float = 1.0
@export var is_shaking: bool = false

func _ready():
	SignalManager.CamShake.connect(CamShake)

func _process(_delta):
	if is_shaking:
		position += Vector2(randf_range(-1.0, 1.0) * shake_strength, randf_range(-1.0, 1.0) * shake_strength)

func CamShake():
	is_shaking = true
	await get_tree().create_timer(0.4).timeout
	is_shaking = false
	position = Vector2(0.0, 0.0)
