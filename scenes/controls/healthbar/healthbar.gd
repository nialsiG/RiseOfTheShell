extends Control
class_name HealthBar

@onready var progress_bar = %ProgressBar

signal Death

func SetHealth(value: int, max_value: int): 
	progress_bar.max_value = float(max_value)
	progress_bar.value = float(value)

func LoseHealth(amount: int):
	var value: int = int(progress_bar.value) - amount
	if value <= 0:
		progress_bar.value = 0
		Death.emit()
	else:
		progress_bar.value = float(value)
		pass
