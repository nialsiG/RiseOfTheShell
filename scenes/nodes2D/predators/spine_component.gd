extends SpineSprite
class_name SpineComponent


func Play(anim: String, loop: bool = true):
	get_animation_state().set_animation(anim, loop, 0)

func PlayIdle():
	Play("Idle")

func PlaySleep():
	Play("Sleep")

func PlayBite():
	Play("Bite", false)

func PlaySwim():
	Play("Swim")

func PlayMove():
	Play("Move")


func SetSkin(skin: String):
	var new_skin: SpineSkin = skeleton_data_res.find_skin(skin)
	if !new_skin:
		print("SpineAnimationComponent: skin not found (", skin, ")")
		return
	get_skeleton().set_skin(new_skin)
