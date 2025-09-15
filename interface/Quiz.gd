extends Control
var story_temp = "story1"
var selected = []
var current = 0
var qset = []
var answer = {0: "",1: "",2: "",3: "", 4: "",5: "",6: "",7: "",8: "",9: "",10: "",11: "",12: "",13: "", 14: "",15: "",16: "",17: "",18: "",19: "", 20:""}
var score = 0
var time = 600 #seconds
var elapsed = 0
var timetaken = ""
var is_success = false
export var max_score = 10
var time_up = false

func _ready():
	#loads the json data
	load_questions()
	
	#sets the values of each lables 
	intialize()

func intialize():
	#sets the values of each lables 
	$NinePatchRect/ContentContainer/left/HBoxContainer/lblnumber.text = str(current+1)
	$NinePatchRect/ContentContainer/right/lblquestion.text = qset[current].get("question")
	
	var choices = qset[current].get("choices")
	
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox1/lbltext.text = choices[0]
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox2/lbltext.text = choices[1]
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox3/lbltext.text = choices[2]
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox4/lbltext.text = choices[3]
	
	$NinePatchRect/ContentContainer/btnback.visible = false
	$NinePatchRect/TimerContainer.visible = false
	$NinePatchRect/ContentContainer.visible = false
	$NinePatchRect/ContentContainer/btncomplete.visible = false
	$NinePatchRect/SummaryContainer.visible = false
	
	#connects to the signal from OptionContainer
	$NinePatchRect/ContentContainer/right/OptionContainer.connect("choice_selected", self, "_on_choice_selected")
	#connects to the signal from ConfirmationDialog
	$NinePatchRect/ConfirmationDialog.connect("is_confirmed", self, "_handle_summary")
	
	_update_timer()
 
func load_questions():
	#creates new file then checks if it exist
	var file = File.new()
	if file.file_exists("res://json/Questions.txt"):
		file.open("res://json/Questions.txt", File.READ)
		var json_string = file.get_as_text()
		file.close()

		# Parse the JSON string
		var json_data = JSON.parse(json_string)
		
		#checks if the json is parsed
		if json_data.error == OK:
			#gets the json data then iterate though it
			var data = json_data.result
			#gets random max_score questions from the json file
			for i in range(max_score):
				var is_unique = false
				var number = 0
				
				while !is_unique:
					#checks if the question is already been added to the list then if not add it
					number = randi() % 40
					if !selected.has(number) and number:
						is_unique = true
						selected.append(number)
						var set = data[story_temp][str(number)]
						set["choices"].shuffle()
						qset.append(set)
						
		else:
			print("Failed to parse JSON: ", json_data.error_string)
	else:
		print("File not found")

func change_set():
	#changes the values of each label when back, next, or complete is pressed
	$NinePatchRect/ContentContainer/left/HBoxContainer/lblnumber.text = str(current+1)
	$NinePatchRect/ContentContainer/right/lblquestion.text = qset[current].get("question")
	
	var choices = qset[current].get("choices")
	
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox1/lbltext.text = choices[0]
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox2/lbltext.text = choices[1]
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox3/lbltext.text = choices[2]
	$NinePatchRect/ContentContainer/right/OptionContainer/HBox4/lbltext.text = choices[3]


func _on_btnback_pressed():
	GlobalSoundEffects.sfx_play('click')
	if !time_up:
		#called when btnback is pressed
		current -= 1 # reduce the page counter
		
		#animates the page then change the label values
		$NinePatchRect/AnimationPlayer.stop()
		$NinePatchRect/AnimationPlayer.play("back")
		change_set()
		set_choice_selected()
		
		# checks if what button should be displayed
		if current == 0:
			$NinePatchRect/ContentContainer/btnback.visible = false
		
		elif current == max_score - 2:
			$NinePatchRect/ContentContainer/btnnext.visible = true
			$NinePatchRect/ContentContainer/btncomplete.visible = false
		


func _on_btnnext_pressed():
	GlobalSoundEffects.sfx_play('click')
	if !time_up:
		#called when btnnext is pressed
		current +=1 # increament the page counter
		
		#animates the page then change the label values
		$NinePatchRect/AnimationPlayer.stop()
		$NinePatchRect/AnimationPlayer.play("next")
		change_set()
		set_choice_selected()
		
		# checks if what button should be displayed
		if current == max_score - 1:
			$NinePatchRect/ContentContainer/btnnext.visible = false
			$NinePatchRect/ContentContainer/btncomplete.visible = true
		
		elif current == 1:
			$NinePatchRect/ContentContainer/btnback.visible = true

func _on_choice_selected(choice):
	#sets the current answer for the current page
	answer[current] = choice

func set_choice_selected():
	#sets the current answer for the current page in the UI
	$NinePatchRect/ContentContainer/right/OptionContainer._set_choice(answer[current])

func _on_btncomplete_pressed():
	GlobalSoundEffects.sfx_play('click')
	if !time_up:	
		#shows ConfirmationDialog
		$NinePatchRect/ConfirmationDialog.show()
	
func _handle_summary(response):
	#handles the summary of the quiz
	if response:#checks if the player selected yes then its true
		score = 0
		#iterates through the list of the player answer and anwer key then calculate the score
		for index in range(max_score):
			if answer[index] == qset[index].get("answer"):
				score +=1	
				
					

		print(score)
		$NinePatchRect/AnimationPlayer.play_backwards("close")
		#checks if the score has reached 75%
		if  score >= ((75 * max_score) / 100):
			is_success = true


func _on_AnimationPlayer_animation_finished(anim_name):
	#checks if the animation is done then starts new animation
	if anim_name == "open":
		$NinePatchRect/TimerContainer/hourglass_animation.play("start")
	if anim_name == "close":
		$NinePatchRect/SummaryContainer._set_summary(max_score, score,timetaken, is_success)
		$NinePatchRect/AnimationPlayer.play("summary_show")
		

func _on_hourglass_animation_animation_finished(anim_name):
	#checks if the animation is done then starts new animation
	if anim_name == "start":
		$NinePatchRect/TimerContainer/hourglass_animation.play("drip")


func _on_Timer_timeout():
	#increaments the elapsed time then decrease the time then displays it
	if time > 0:
		time -= 1
		elapsed += 1
		_update_timer()
	else:
		#stops the timer then shows the summary
		$NinePatchRect/TimerContainer/hourglass_animation.play("empty")
		$NinePatchRect/ContentContainer/Timer.stop()
		time_up = true
		_handle_summary(true)
	
func _update_timer():
	#calculates the current remaining time
	var minutes = time / 60
	var seconds = time % 60
	
	if seconds < 10:
		seconds = "0"+str(seconds)
	$NinePatchRect/TimerContainer/lbltime.text = str(minutes) +":" + str(seconds)
	
	#calculates the time elapsed time
	minutes = elapsed / 60
	seconds = elapsed % 60
	
	if seconds < 10:
		seconds = "0"+str(seconds)
		
	timetaken = str(minutes) +":" + str(seconds)
	
