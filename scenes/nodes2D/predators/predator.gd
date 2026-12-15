extends CharacterBody2D
class_name Predator

@onready var spine_component: SpineComponent = %SpineComponent
@onready var move_component: MoveComponent = %MoveComponent
@onready var attack_component: AttackComponent = %AttackComponent

@export var attack: int = 50

func _ready():
	if spine_component is SpineComponent:
		spine_component.SetSkin("Skin_A")
	attack_component.attack = attack
