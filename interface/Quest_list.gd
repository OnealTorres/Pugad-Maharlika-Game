extends Control

#var story = Tracker.get_current_story()
var story = Tracker.get_current_story()
var quest = "1"
var title = ""
var location = ""
var description = ""
var objectives = {}
var reward = "" 
var state = false
signal pop_up_closed(state)
# Load the Json Data once then store it on for later
var quest_data = {}
#For DB and visibility Status
var status = ""
#Button Visibility
var is_visible = false

# Array of btn quest to access easily
var btn_quests = []

# Creating a variable for the Accept Button
onready var accept_button = $NinePatchRect/content/details_cont/accept_btn
# Called when the node enters the scene tree for the first time.
func _ready():
	 # Load the JSON file
	var file = File.new()
	if file.file_exists("res://json/Quest.txt"):
		file.open("res://json/Quest.txt", File.READ)
		var json_string = file.get_as_text()
		file.close()

		# Parse the JSON string
		var json_data = JSON.parse(json_string)

		if json_data.error == OK:
			quest_data = json_data.result
		else:
			print("Failed to parse JSON: ", json_data.error_string)
	else:
		print("File not found")
	
	#Initialize the button array
	btn_quests = [
		$NinePatchRect/content/details_cont/ScrollContainer/VBoxContainer/btnquest1,
		$NinePatchRect/content/details_cont/ScrollContainer/VBoxContainer/btnquest2,
		$NinePatchRect/content/details_cont/ScrollContainer/VBoxContainer/btnquest3,
		$NinePatchRect/content/details_cont/ScrollContainer/VBoxContainer/btnquest4,
		$NinePatchRect/content/details_cont/ScrollContainer/VBoxContainer/btnquest5,
		$NinePatchRect/content/details_cont/ScrollContainer/VBoxContainer/btnquest6
	]
	
	
	update_quest_info()
	#connects to the signal from ConfirmationDialog
	$NinePatchRect/ConfirmationDialog.connect("is_confirmed", self, "_on_confirmation_btnyes")

	
	
	
 
func update_quest_info():
	
	if quest_data.has(story) and quest_data[story].has(quest):
		
		title = quest_data[story][quest]["title"]
		location = quest_data[story][quest]["location"]
		description = quest_data[story][quest]["description"]
		objectives = quest_data[story][quest]["objectives"]
		reward = quest_data[story][quest]["reward"]
		
		var objective_text = "Confront or negotiate with "
		for enemy_name in objectives["enemies"].keys():
			objective_text += "(" + str(objectives["enemies"][enemy_name]) + ") " + enemy_name + ", "
		objective_text = objective_text + " to complete your quest."
			
		$NinePatchRect/content/details_cont/HBoxContainer/storytitle.text = title
		$NinePatchRect/content/details_cont/HBoxContainer2/storylocation.text = location
		$NinePatchRect/content/details_cont/HBoxContainer3/VBoxContainer/storydescription.text = description
		$NinePatchRect/content/details_cont/HBoxContainer5/VBoxContainer/ScrollContainer/storyobjectives.text = objective_text
		$NinePatchRect/content/details_cont/HBoxContainer4/storyreward.text = reward
	else:
		print("The Quest Data for story: ", story, "Quest no.: ", quest, " not found")
	
	
	
	# Checks the Quest Availability	 then increment it 
	var progress = Tracker.get_progress()
	var current_story = Tracker.get_current_story()
	var completed = progress.stories[current_story].completed
	#status == "unavailable" or status == "completed"
		
	if int(quest) <= int(completed)+1:
		accept_button.visible = true		
		
	else:
		accept_button.visible = false
	
func _on_btnquest1_pressed():
	GlobalSoundEffects.sfx_play('click')
	story
	quest = "1"
	update_quest_info()

func _on_btnquest2_pressed():
	GlobalSoundEffects.sfx_play('click')
	story 
	quest = "2"
	update_quest_info()

func _on_btnquest3_pressed():
	GlobalSoundEffects.sfx_play('click')
	story 
	quest = "3"
	update_quest_info()
	
func _on_btnquest4_pressed():
	GlobalSoundEffects.sfx_play('click')
	story
	quest = "4"
	update_quest_info()
	
func _on_btnquest5_pressed():
	GlobalSoundEffects.sfx_play('click')
	story 
	quest = "5"
	update_quest_info()

func _on_btnquest6_pressed():
	GlobalSoundEffects.sfx_play('click')
	story
	quest = "6" 
	update_quest_info()
	
func _on_accept_btn_pressed():
	GlobalSoundEffects.sfx_play('click')
	$NinePatchRect/ConfirmationDialog.show()
	
				
func _on_confirmation_btnyes(response):
	if response:
		Tracker.reset_quest()
		Tracker.set_parameters(story, quest)	
		Tracker.set_is_quest_taken(true)
		Tracker.set_is_quest_loaded(false)
		GlobalMusic.set_music_quest()
#		print(Tracker.get_parameters())
		get_tree().change_scene("res://interface/Narration.tscn")
	
	# Check if quest is quest 6 then if quiz is taken if false then take quiz then check if player got the passing score then if true they will proceed to the boss fight , after boos fight is quest 6 Continueation
#	if quest == "6" and response:
#		if not Tracker.get_set_is_quiz_taken():
#			Tracker.reset_quest()
#			Tracker.set_parameters(story, quest)	
#			Tracker.set_is_quiz_taken(true)
#			Tracker.set_is_quest_loaded(false)
#			get_tree().change_scene("res://interface/Narration.tscn")

func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	$".".visible = is_visible
	emit_signal("pop_up_closed")


func _on_available_btn_pressed():
	GlobalSoundEffects.sfx_play('click')
	# Iterate through the buttons then update their visibility based on the status
	var progress = Tracker.get_progress()
	var current_story = Tracker.get_current_story()
	var completed = progress.stories[current_story].completed
	for i in range(btn_quests.size()):
		if i <= int(completed) :
			btn_quests[i].visible = true
			btn_quests[i].disabled = false
		else:
			btn_quests[i].visible = false
			btn_quests[i].disabled = true

func _on_completed_btn_pressed():
	GlobalSoundEffects.sfx_play('click')
	var progress = Tracker.get_progress()
	var current_story = Tracker.get_current_story()
	var completed = progress.stories[current_story].completed
	for i in range(btn_quests.size()):
		if i < int(completed):
			btn_quests[i].visible = true
			btn_quests[i].disabled = false
		else:
			btn_quests[i].visible = false
			btn_quests[i].disabled = true

func _on_all_btn_pressed():
	GlobalSoundEffects.sfx_play('click')
	# Show all quest 
	for btn in btn_quests:
		btn.visible = true
		btn.disabled = false

func _process(delta):
	# Get current Story
	if Tracker.get_quest_completed():
		var progress = Tracker.get_progress()
		var parameters = Tracker.get_parameters()
		var current_story = parameters.story
		var current_quest = parameters.quest
		progress.stories[current_story].completed = current_quest
		Tracker.set_progress(progress)
#		print((progress.stories[Tracker.get_current_story()]).completed)
#		var count_complete_quest = int(progress.stories[Tracker.get_current_story()].completed)
#
#		var index = count_complete_quest - 1
#		# Ensure the count is within the bounds of the quest_status array
#		if index < quest_status.size() and index >= 0:
#			# Mark the current quest as completed
#			quest_status[index] = "completed"
#			# If there is a next quest, mark it as available
#			if index + 1 < quest_status.size():
#				quest_status[index + 1] = "available"

