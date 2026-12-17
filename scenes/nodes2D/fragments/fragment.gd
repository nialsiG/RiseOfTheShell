extends Area2D
class_name Fragment

@onready var sprite_2d: Sprite2D = %Sprite2D

func SetTexture(texture: Texture2D):
	sprite_2d.texture = texture

func SpawnAt(x: float):
	# Raycast
	var query = PhysicsRayQueryParameters2D.create(Vector2(x, -500), Vector2(x, 500), 2)
	var result = get_world_2d().direct_space_state.intersect_ray(query)
	if result.size() < 1:
		return
	global_position = Vector2(result["position"])
