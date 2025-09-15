extends Control

var story = ""
var quest = ""
var title = ""
var text = ""
var parameters = Tracker.get_parameters()
var narration_data = {}
var citations = {
	"story1" : "Esteria, P. (n.d.). The True Story of Diego Silang, A Philippine Patriot. Kahimyang.com. https://tinyurl.com/yc62tyzp",
	"story2" : '"Silang, Gabriela (1731–1763) ." Women in World History: A Biographical Encyclopedia. . Retrieved November 10, 2024 from Encyclopedia.com: https://tinyurl.com/y5k6c7x4',
}

func _ready():
	load_narration_data()
	
	if Tracker.has_parameters():
		parameters = Tracker.get_parameters()
		story = parameters.story
		quest = parameters.quest
		$NinePatchRect/labelcontainer/lblcitation.text = "-"+citations[story]
		
		print("The Story: ", story, " Quest no: ", quest)
		update_narration_info()
	
	else:
		print("Parameter Not Found!")
	
# Load the JSON file
func load_narration_data():
	var file = File.new()
	if file.file_exists("res://json/Narration.txt"):
		file.open("res://json/Narration.txt", File.READ)
		var json_string = file.get_as_text()
		file.close()

		# Parse the JSON string
		var json_data = JSON.parse(json_string)

		if json_data.error == OK:
			narration_data = json_data.result
			
		else:
			print("Failed to parse JSON: ", json_data.error_string)
	else:
		print("File not found")
	
func update_narration_info():
	if story in narration_data and quest in narration_data[story]:
		title = narration_data[story][quest]["title"]
		text = narration_data[story][quest]["text"]	
		
		$NinePatchRect/labelcontainer/lblchaptername.text = title
		$NinePatchRect/labelcontainer/lblnarration.text = text

		$NinePatchRect/labelcontainer/lblnarration/Tween.interpolate_property($NinePatchRect/labelcontainer/lblnarration, "percent_visible", 0.0, 1.0, 20.0, Tween.TRANS_LINEAR, Tween.EASE_OUT_IN )
		$NinePatchRect/labelcontainer/lblnarration/Tween.start()
	else:
		print("The Narration Data for story: ", story, "Quest no.: ", quest, " not found")

# This Trigger when is_pressed
func _on_TextureButton_pressed():
	GlobalSoundEffects.sfx_play('click')
	$NinePatchRect/AnimationPlayer.play_backwards("close")
				
# Close the animation then return to Deigo-World
func _on_AnimationPlayer_animation_finished(anim_name):
	if anim_name == "close":
		get_tree().change_scene("res://scenes/diego world/Deigo-World.tscn")
