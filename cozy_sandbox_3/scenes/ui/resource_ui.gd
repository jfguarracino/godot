extends Control

@onready var player = get_tree().get_first_node_in_group('Player')

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_resources()
	$HBoxContainer.anchor_bottom = 1.2
	$HBoxContainer.anchor_top = 1.2


func update_resources():
	for resource in player.resources:
		$HBoxContainer.get_child(resource).get_child(0).text = str(player.resources[resource])
		
	tween_animation(1)
	$Timer.start()


func _on_timer_timeout() -> void:
	tween_animation(1.2)


func tween_animation(target : float):
	var tween = get_tree().create_tween()
	tween.set_parallel()
	tween.tween_property($HBoxContainer, 'anchor_bottom', target, 0.5)
	tween.tween_property($HBoxContainer, 'anchor_top', target, 0.5)
