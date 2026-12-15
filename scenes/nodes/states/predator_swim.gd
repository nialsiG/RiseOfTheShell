extends State
class_name PredatorSwim

@onready var move_component: MoveComponent = %MoveComponent
@onready var spine_component: SpineComponent = %SpineComponent
#@onready var detection_component: DetectionComponent = %DetectionComponent

var timer: float = 0.0
var count: int = 0

func OnStateEnter():
	move_component.target_position_reached.connect(ChangeTarget)
	ChangeTarget()
	spine_component.PlaySwim()
	#detection_component.Disable(false)

func OnStateExit():
	if move_component.target_position_reached.is_connected(ChangeTarget):
		move_component.target_position_reached.disconnect(ChangeTarget)
	#detection_component.Disable(true)

func Update(delta):
	move_component.Move(delta)
	timer += delta
	if timer >= 4.0:
		ChangeTarget()

func ChangeTarget():
	print("change target ", count)
	var delta = Vector2(randf_range(100, 500) * [-1.0, 1.0].pick_random(), randf_range(100, 500) * [-1.0, 1.0].pick_random())
	var new_target: Vector2 = move_component.global_position + delta
	move_component.SetTargetPosition(new_target)
	timer = 0
	count += 1
	if count >= 3:
		count = 0
		transition.emit('PredatorIdle')
