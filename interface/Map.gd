extends Node2D

var state = false

signal map_toggled(state)

func _on_btnmap_pressed():
	GlobalSoundEffects.sfx_play('click')
	var position = get_node("MapContainer/MapParts/"+Portals._get_recent_loc_key()+"/Position2D").global_position
	$MapContainer/MapParts/pin.set_global_position(position)
	state = !state
	
	if state:
		$MapContainer.visible = state
		$MapContainer/AnimationPlayer.play("open")
		get_parent().get_parent().current_ui_pressed = "Map"
		get_parent().get_parent()._movement_allowed(false)
		emit_signal("map_toggled", !state)

	else:
		$MapContainer/AnimationPlayer.play_backwards("open")

func _on_AnimationPlayer_animation_finished(anim_name):
	
	if !state:
		$MapContainer.visible = state
		get_parent().get_parent().current_ui_pressed = "Map"
		get_parent().get_parent()._movement_allowed(true)
		emit_signal("map_toggled",true)
		print("Animation Done")
