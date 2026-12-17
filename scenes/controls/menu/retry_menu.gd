extends Control

func _ready():
	SignalManager.GameOver.connect(Show)
	hide()

func _on_start_button_pressed():
	SignalManager.StartGame.emit()
	SoundManager.PlaySound(Enums.sound_effects.CLICK)
	Hide()

func Show():
	show()

func Hide():
	hide()


func _on_button_mouse_entered():
	SoundManager.PlaySound(Enums.sound_effects.HOVER)
