extends Node

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

const THE_WHITE_DOVE_COLLECTIVE = preload("uid://cl8v1oahcu575")

func _ready():
	UpdateVolume()

func PlayMusic(soundtrack: Enums.soundtracks):
	if !audio_stream_player:
		return
	match soundtrack:
		Enums.soundtracks.MAIN:
			audio_stream_player.stream = THE_WHITE_DOVE_COLLECTIVE
	audio_stream_player.play()

func UpdateVolume():
	audio_stream_player.volume_linear = GameSettings.global_volume * GameSettings.music_volume
