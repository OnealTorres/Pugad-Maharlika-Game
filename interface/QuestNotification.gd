extends Control

var quest_data = {}
var story = ""
var quest = ""
var title = ""
var objectives = ""
var is_visible = false
# Called when the node enters the scene tree for the first time.
func _ready():
	load_quest_data()
	quest_progress()
#	var visibility_quest = $btnquest
#	if visibility_quest:
#		visibility_quest.connect("toggled", self, "_show_quest")
#		visibility_quest.connect("toggled", self, "_hide_quest")
#	else:
#		print("Button for Quest Not Found!")
		
	if Tracker.get_is_quest_taken():
		$NinePatchRect/lblno_quest.visible = false
		
	if not Tracker.get_quest_completed() and Tracker.get_is_quest_taken():
		$NinePatchRect/imgquest_title.visible = true
		$NinePatchRect/ScrollContainer.visible =  true
	else:
		$NinePatchRect/imgquest_title.visible = false
		$NinePatchRect/ScrollContainer.visible =  false
		
func load_quest_data():
	# Json File Handling
	var file = File.new()
	if file.file_exists("res://json/Quest.txt"):
		file.open("res://json/Quest.txt", File.READ)
		var json_string = file.get_as_text()
		file.close()	
	# JSON parse
		var json_data = JSON.parse(json_string)
		
		if json_data.error == OK:
			quest_data = json_data.result
		else:
			print("Failed to parse JSON: ", json_data.error_string)
	else:
		print("Non Existent File")
		
func update_quest():
	if quest_data.has(story) and quest_data[story].has(quest):
		title = quest_data[story][quest]["title"]
		objectives = quest_data[story][quest]["objectives"]
		
		var objective_text = "Type: " + objectives["type"] + "\nSpecifics: \n"
		for enemy_name in objectives["enemies"].keys():
			objective_text += enemy_name + ": " + str(objectives["enemies"][enemy_name]) + " \n"
		
		$NinePatchRect/imgquest_title/lblquest_title.text = title
		$NinePatchRect/ScrollContainer/lbllist_objectives.text = objective_text
		
	else:
		print("Quest Data not found")
		
func _show_quest():
	$NinePatchRect.visible = true

func _hide_quest():
	$NinePatchRect.visible = false

func _on_btnquest_toggled(button_pressed):
	GlobalSoundEffects.sfx_play('click')
	if button_pressed:
		_show_quest()
	else:
		_hide_quest()

func quest_progress():
	if Tracker.is_quest_taken and Tracker.has_parameters():
		var parameters = Tracker.get_parameters()
		story = parameters.story
		quest = parameters.quest
		
		if quest_data.has(story) and quest_data[story].has(quest):
			update_quest()
			is_visible = true
		else:
			print("Quest Data Not Found")
			
	else:
		print("No parameters Found in the Global Variable")
		
	if Tracker.get_quest_completed():
		$NinePatchRect/imgquest_title.visible =  false
		$NinePatchRect/ScrollContainer.visible = false
		$NinePatchRect/lblno_quest.visible = true
	
