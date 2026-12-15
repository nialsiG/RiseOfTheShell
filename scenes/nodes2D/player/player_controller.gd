extends Node2D

@onready var player_character: PlayerCharacter

const PLAYER_CHARACTER = preload("uid://dqwrhmytfg8x1")

func _ready():
	SignalManager.StartGame.connect(OnStart)

func _unhandled_input(event):
	if event.is_action_pressed("left_click"):
		player_character.MoveTo(get_global_mouse_position().x)

func OnStart():
	if player_character:
		player_character.queue_free()
		await get_tree().create_timer(0.2)
	var instance: PlayerCharacter = PLAYER_CHARACTER.instantiate()
	add_child(instance)
	player_character = instance
