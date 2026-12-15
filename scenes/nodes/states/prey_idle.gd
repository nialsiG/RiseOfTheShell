extends State
class_name PreyIdle

@onready var spine_component: SpineComponent = %SpineComponent

func OnStateEnter():
	spine_component.PlayIdle()
