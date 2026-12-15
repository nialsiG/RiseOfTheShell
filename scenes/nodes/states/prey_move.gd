extends State
class_name PreyMove

@onready var spine_component: SpineComponent = %SpineComponent

func OnStateEnter():
	spine_component.PlayMove()
