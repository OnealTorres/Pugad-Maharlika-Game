extends TextureButton

var notif_status = false
var notif_title = ""
var notif_id = null

func set_notif_status(status, title, id):
	notif_id = id
	# Set the img
	if status:
		$open_msg.visible = true
	else:
		$closed_msg.visible = true
	# Set the notif Title
	$notif_title.text = title

func _on_btnmessage_pressed():
	GlobalSoundEffects.sfx_play('click')
	Tracker.current_notification = notif_id
	get_tree().change_scene("res://interface/NotificationMessage.tscn")
	
