extends Control
class_name Menu

func _ready():
	MusicManager.PlayMusic(Enums.soundtracks.MENU)
	SignalManager.StartGame.connect(MusicManager.PlayMusic.bind(Enums.soundtracks.MAIN))

func _on_start_button_pressed():
	SignalManager.StartGame.emit()
	SoundManager.PlaySound(Enums.sound_effects.CLICK)
	hide()


func _on_button_mouse_entered():
	SoundManager.PlaySound(Enums.sound_effects.HOVER)
