extends State
class_name PredatorIdle

@onready var spine_component: SpineComponent = %SpineComponent
@onready var predator: Predator = $"../.."

var timer: float = 0.0
var idle_duration: float = 1.0
var next_state: NextState = NextState.SWIM
enum NextState {
	SWIM,
	CHASE
}

func OnStateEnter():
	idle_duration = 3.0
	timer = 0.0
	spine_component.PlayIdle()

func Update(_delta: float):
	timer += _delta
	if timer >= idle_duration:
		match next_state:
			NextState.SWIM:
				transition.emit("PredatorSwim")
			NextState.CHASE:
				transition.emit("PredatorChase")
		next_state = (next_state + 1) % (NextState.size()) as NextState
