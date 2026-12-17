extends State
class_name CrabIdle

@onready var spine_component: SpineComponent = %SpineComponent
@onready var crab: Crab = $"../.."

func OnStateEnter():
	spine_component.PlayIdle()
	if crab.is_leader:
		SignalManager.FreeFlag.emit()
