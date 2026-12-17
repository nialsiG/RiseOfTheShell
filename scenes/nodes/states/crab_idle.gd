extends State
class_name CrabIdle

@onready var spine_component: SpineComponent = %SpineComponent

func OnStateEnter():
	spine_component.PlayIdle()
