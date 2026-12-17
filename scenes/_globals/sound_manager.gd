extends Node

@export var audio_stream_player_bus: Array[AudioStreamPlayer]

const CLICK = preload("uid://b68jg8pofcaml")
const FAILURE = preload("uid://smjct1b5siqk")
const HOVER = preload("uid://b8u4g7gttedjc")

var can_play_sounds: bool
var index: int

func _ready():
	UpdateVolume()
	await get_tree().create_timer(0.5)
	can_play_sounds = true

func PlaySound(soundtrack: Enums.sound_effects):
	if !can_play_sounds:
		return
	var audio_stream_player: AudioStreamPlayer = audio_stream_player_bus[index]
	match soundtrack:
		Enums.sound_effects.HOVER:
			audio_stream_player_bus[index].stream = CLICK
		Enums.sound_effects.CLICK:
			audio_stream_player_bus[index].stream = CLICK
		Enums.sound_effects.MOVE:
			audio_stream_player_bus[index].stream = CLICK
		Enums.sound_effects.ATTACK:
			audio_stream_player_bus[index].stream = CLICK
		Enums.sound_effects.HIT:
			audio_stream_player_bus[index].stream = CLICK
		Enums.sound_effects.GAME_OVER:
			audio_stream_player_bus[index].stream = FAILURE
	audio_stream_player.play()
	index = (index + 1) % audio_stream_player_bus.size()

func UpdateVolume():
	for stream in audio_stream_player_bus:
		stream.volume_linear = GameSettings.global_volume * GameSettings.sfx_volume
