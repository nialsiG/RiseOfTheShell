extends Node2D

@onready var player_character: PlayerCharacter = $PlayerCharacter

func _unhandled_input(event):
	if event.is_action_pressed("left_click"):
		player_character.MoveTo(get_global_mouse_position().x)
