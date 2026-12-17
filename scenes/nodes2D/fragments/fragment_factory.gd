extends Node2D
class_name FragmentFractory

@export var fragment_texture_array: Array[Texture2D]

const FRAGMENT = preload("uid://dilauxuygkkl4")

func _ready():
	SignalManager.SpawnFragments.connect(SpawnFragments)

func SpawnFragments(amount: int, x: float):
	for i in amount:
		call_deferred("SpawnFragment", x)

func SpawnFragment(x: float):
	var instance: Fragment = FRAGMENT.instantiate()
	add_child(instance)
	instance.SetTexture(fragment_texture_array.pick_random())
	instance.SpawnAt(x + randf_range(-30, 30))
