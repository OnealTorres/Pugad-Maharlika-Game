extends Control

var diego_completed = 0
var gabriela_completed = 0
var file_path = "user://json/Settings.txt"

# This part is for unlock functinoality of progress 
onready var diego_progress = $ScrollContainer/HBoxContainer/Diego/diegoprog
onready var gabriela_progress = $ScrollContainer/HBoxContainer/Gabriela/gabrielaprog
onready  var next_story = $ScrollContainer/HBoxContainer/Gabriela
#Create a variable 
onready var lock_mode = $ScrollContainer/HBoxContainer/Gabriela/locked 
#
#
#Call the variable
func _ready():
#	Set the image and Label to invinsible
	lock_mode.visible = true
	API.handle_get_request(true, "/game/progress")
	

func _process(delta):
	if(API.has_payload()):#checks if there is a payload after a request
		var payload = API.get_payload()
		
		if payload.has("gamedata"):
			var progress = (payload.gamedata)[0].acc_progress #destructuring the game data
			Tracker.set_progress(progress)
			DataStorage.set_game_data(progress) #
			 
			var story1 = progress.stories.story1
			var story2 = progress.stories.story2
			
			diego_completed = (int(story1.get("completed"))) 
			gabriela_completed = (int(story2.get("completed")))
			_initialze_history(story1)


func _on_Diego_button_down():
	
	$"ScrollContainer/HBoxContainer/Diego/diego-anim".play("RESET")


func _on_Diego_button_up():
	$"ScrollContainer/HBoxContainer/Diego/diego-anim".play("on_release")


func _on_Gabriela_button_down():
	$"ScrollContainer/HBoxContainer/Gabriela/gabriela-anim".play("on_press")


func _on_Gabriela_button_up():
	$"ScrollContainer/HBoxContainer/Gabriela/gabriela-anim".play("on_release")


func _on_Diego_pressed():
	Tracker.set_is_history(true)
	Tracker.set_current_story("story1")
	GlobalSoundEffects.sfx_play('click')
	var file = File.new()  # Create a new File object
	if file.file_exists(file_path):  # Check if the file exists
		if file.open(file_path, File.READ) == OK:  # Open the file in read mode
			var file_content = JSON.parse(file.get_as_text()) # Read the entire content
			file.close()  # Close the file after reading

			if file_content.error == OK:
				var result = file_content.result
				
				if not result.tutorial:
					get_tree().change_scene("res://interface/Tutorial.tscn")
				else:
					get_tree().change_scene("res://interface/Introduction.tscn")


func _on_btnback_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")

func _initialze_history(story1):
	
	diego_progress.value = diego_completed
	gabriela_progress.value = gabriela_completed
	#if deigo_completed >= 100 and story1.get("quiz") and story1.get("boss"):
	
	if diego_completed >= 6 and story1.quiz and story1.boss:	
		#The Progress will be disable if it does not reach the maximum 
		next_story.disabled = false
		lock_mode.visible = false
		# Show`s Complete Text
		$ScrollContainer/HBoxContainer/Diego/NinePatchRect.visible = true
	elif gabriela_completed >= 6:
		$ScrollContainer/HBoxContainer/Gabriela/NinePatchRect.visible = true
		

func set_progress_manunally(value):
	diego_progress.value = value
	gabriela_progress.value = value
#
# If the button becomes accessable
func _on_Gabriela_pressed():
	GlobalSoundEffects.sfx_play('click')
	if not next_story.disabled:
		Tracker.set_is_history(true)
		Tracker.set_current_story("story2")
		#Proceeds to gabriela silangs story
		get_tree().change_scene("res://interface/Introduction.tscn")
