extends Node2D
class_name RallyComponent

var player: Crab

@onready var rally_area_2d: Area2D = %RallyArea2D

func _ready():
	player = get_parent()
	rally_area_2d.monitoring = false
	await get_tree().create_timer(0.5).timeout
	rally_area_2d.monitoring = true

func OnStart():
	await get_tree().create_timer(0.5).timeout
	rally_area_2d.monitoring = true

func _on_rally_area_2d_body_entered(body):
	if body is Crab and body != player:
		if !body.leader:
			body.SetLeader(player)

func _on_rally_area_2d_area_entered(area):
	if area is Fragment:
		var tween: Tween = get_tree().create_tween()
		tween.tween_property(area, "global_position", global_position, 0.3)
		tween.tween_callback(CollectFragment.bind(area))

func CollectFragment(fragment: Fragment):
	SignalManager.AddFragments.emit(1)
	fragment.queue_free()
