extends Node2D
class_name FragmentFractory

@export var fragment_texture_array: Array[Texture2D]

const SHELL_FRAGMENT = preload("uid://dilauxuygkkl4")

func _ready():
	SignalManager.SpawnFragments.connect(SpawnFragments)

func SpawnFragments(amount: int, origin: Vector2):
	for i in amount:
		var instance: ShellFragment = SHELL_FRAGMENT.instantiate()
		add_child(instance)
		instance.SetTexture(fragment_texture_array.pick_random())
		instance.position = origin + Vector2(randf_range(-10.0, 10.0), -50)
