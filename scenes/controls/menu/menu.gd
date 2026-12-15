extends Control
class_name Menu


func _on_start_button_pressed():
	SignalManager.StartGame.emit()
	hide()
