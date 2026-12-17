extends State
class_name CrabMove

@onready var spine_component: SpineComponent = %SpineComponent

func OnStateEnter():
	spine_component.PlayMove()
