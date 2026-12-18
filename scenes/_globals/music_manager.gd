extends Node

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@export var main_soundtracks: Array[AudioStream]
@export var menu_soundtrack: AudioStream

var main_index: int = 0

func _ready():
	UpdateVolume()

func PlayMusic(soundtrack: Enums.soundtracks):
	if !audio_stream_player:
		return
	match soundtrack:
		Enums.soundtracks.MAIN:
			if main_soundtracks.size() < 1:
				print("MusicManager: no soundtrack available")
				return
			audio_stream_player.stream = main_soundtracks[main_index]
			main_index = (main_index + 1) % main_soundtracks.size()
		Enums.soundtracks.MENU:
			audio_stream_player.stream = menu_soundtrack
	audio_stream_player.play()

func UpdateVolume():
	audio_stream_player.volume_linear = GameSettings.global_volume * GameSettings.music_volume
