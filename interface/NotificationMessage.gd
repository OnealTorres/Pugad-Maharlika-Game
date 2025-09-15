extends Control

func _ready():
	var notifications = DataStorage.get_notifications()	
	for notif in notifications:
		if notif.ntf_id == Tracker.get_current_notification():
			if not notif.ntf_status:
				API.handle_put_request(false,'/game/notification/read',{"ntf_id" : Tracker.get_current_notification()})
			$NinePatchRect2/ScrollContainer/VBoxContainer/HBoxContainer/NinePatchRect/txttitle.text = notif.note_title
			$NinePatchRect2/ScrollContainer/VBoxContainer/HBoxContainer/NinePatchRect/txtbody.text = notif.note_message
			break
	
func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Notification.tscn")

func _on_btndelete_pressed():
	GlobalSoundEffects.sfx_play('click')
	API.handle_put_request(false,'/game/notification/delete', {"ntf_id" : Tracker.get_current_notification()})
	get_tree().change_scene("res://interface/Notification.tscn")
	

		
		
