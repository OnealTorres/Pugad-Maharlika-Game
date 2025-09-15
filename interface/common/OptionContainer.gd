extends VBoxContainer

var choice = ""
signal choice_selected(choice)

func _get_choice():
	#returns the choice that was made
	return choice
	
func _reset_choices():
	
	#resets the choices selected
	choice = ""
	$HBox1/Option1.pressed = false
	$HBox2/Option2.pressed = false
	$HBox3/Option3.pressed = false
	$HBox4/Option4.pressed = false
	
func _set_choice(data):
	#resets the previous selected choices 
	_reset_choices()
	
	#iterates through each choices then if matched with the selected answer set it to pressed
	for i in range (1,5):

		var HBox = get_node("HBox"+str(i))
		var option_selected = get_node("HBox"+str(i)+ "/Option"+str(i))
		
		if HBox.get_node("lbltext").text == data:
			option_selected.pressed = true


func _on_Option1_pressed():
	GlobalSoundEffects.sfx_play('click2')
	#emits the signal to pass the selected answer
	emit_signal("choice_selected",  $HBox1/lbltext.text)

func _on_Option2_pressed():
	GlobalSoundEffects.sfx_play('click2')
	#emits the signal to pass the selected answer
	emit_signal("choice_selected",  $HBox2/lbltext.text)

func _on_Option3_pressed():
	GlobalSoundEffects.sfx_play('click2')
	#emits the signal to pass the selected answer
	emit_signal("choice_selected",  $HBox3/lbltext.text)

func _on_Option4_pressed():
	GlobalSoundEffects.sfx_play('click2')
	#emits the signal to pass the selected answer
	emit_signal("choice_selected",  $HBox4/lbltext.text)
