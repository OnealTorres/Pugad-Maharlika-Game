extends Control

func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")
	
func _ready():
	API.handle_get_request(true,"/game/notification")#makes a request to get all player notification from server
	
func _display_notification(notifications):
	
	var notif_list = $NinePatchRect/NotificationContainer/ScrollContainer/VBoxContainer #gets the container for notif
	
	#display each notification in Vboxcontainer
	for notif in notifications:
		var notification = load("res://interface/Message_btn.tscn")#creates an instance of the notification message
		notification = notification.instance()
		var status = notif.ntf_status == true #converts the True to true
		notification.set_notif_status(status, notif.note_title, notif.ntf_id) #status,title,id
		notif_list.add_child(notification) #adding the instance of the notification button in Vboxcontainer
	
func _process(delta):
	if(API.has_payload()):#checks if there is a payload after a request
		var payload = API.get_payload()
		if payload.has("notifications"):
			var notifications = payload.notifications #destructuring notification
			$Loading.queue_free()
			DataStorage.set_notifications(notifications) #saving notification
			_display_notification(notifications) #displaying notification

		
