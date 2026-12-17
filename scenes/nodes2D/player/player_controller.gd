extends Node2D

@onready var player: Crab

const PLAYER = preload("uid://dab45lmr51wrw")
const FLAG = preload("uid://gkqhn813ftvc")

func _ready():
	SignalManager.StartGame.connect(OnStart)

func _unhandled_input(event):
	if event.is_action_pressed("left_click"):
		var mouse_pos = get_global_mouse_position()
		player.MoveTo(mouse_pos.x)
		NewFlag(mouse_pos.x)
	elif event.is_action_pressed("right_click"):
		player.Attack(get_global_mouse_position())
		

func NewFlag(x: float):
	SignalManager.FreeFlag.emit()
	await get_tree().create_timer(0.2).timeout
	var instance = FLAG.instantiate()
	add_child(instance)
	# Raycast
	var query = PhysicsRayQueryParameters2D.create(Vector2(x, -500), Vector2(x, 500), 2)
	var result = get_world_2d().direct_space_state.intersect_ray(query)
	if result.size() < 1:
		return
	instance.global_position = Vector2(result["position"])
	SignalManager.FreeFlag.connect(instance.queue_free)

func OnStart():
	if player:
		player.queue_free()
		await get_tree().create_timer(0.2).timeout
	var instance: Crab = PLAYER.instantiate()
	add_child(instance)
	instance.Initiate()
	instance.position = Vector2(-300, -200)
	player = instance
	player.DeathSignal.connect(OnPlayerDeath)

func OnPlayerDeath():
	SignalManager.GameOver.emit()
