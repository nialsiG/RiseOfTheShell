extends Node2D
class_name RallyComponent

var player: Crab

func _ready():
	player = get_parent()

func _on_rally_area_2d_body_entered(body):
	if body is Crab and body != player:
		if !body.leader:
			body.SetLeader(player)
