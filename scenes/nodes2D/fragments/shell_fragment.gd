extends RigidBody2D
class_name ShellFragment

@onready var sprite_2d: Sprite2D = %Sprite2D

func SetTexture(texture: Texture2D):
	sprite_2d.texture = texture
