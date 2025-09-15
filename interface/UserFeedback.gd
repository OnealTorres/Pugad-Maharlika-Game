extends Control

func submit_feedback(fdbk_type: String, fdbk_title: String, fdbk_message: String):
	var feedback_data = {
		"fdbk_type": fdbk_type,
		"fdbk_title": fdbk_title,
		"fdbk_message": fdbk_message
	}

	# Send feedback data using an HTTP request
	API.handle_post_request(true, "/game/feedback/submit", feedback_data)


func _process(delta):
	if API.has_payload(): # checks if there is a payload after a request
		var feedback = (API.get_payload())
		$Loading.visible = false
		# Check for errors in the profile payload
		if feedback.errors != []:
			$Toast.show_toast(feedback.errors[0].msg)
		else:
			get_tree().change_scene("res://interface/Menu.tscn")


func _on_btnsubmit_pressed():
	GlobalSoundEffects.sfx_play('click')
	# Collect feedback details from the UI
	var fdbk_type = $Container/NinePatchRect/VBoxContainer/HBoxContainer/drptype.text.strip_edges()
	var fdbk_title = $Container/NinePatchRect/VBoxContainer/HBoxContainer/txttitle.text.strip_edges()
	var fdbk_message = $Container/NinePatchRect/VBoxContainer/TextEdit.text.strip_edges()
	
	if fdbk_type == "" or fdbk_title == "" or fdbk_message == "":

		$Toast.show_toast("Please fill out all fields")
	else:
		$Loading.visible = true
		
		# Call the submit_feedback function to send the feedback
		submit_feedback(fdbk_type, fdbk_title, fdbk_message)
	


func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")
