extends YSort

# Called when the node enters the scene tree for the first time.
func _ready():
	check_story()



func check_story():
	var story = Tracker.get_current_story()
	print("Current Story: ", story)
	if has_node("DialogBox"):
		var dialog_box = $DialogBox
		if story == "story1" :
			dialog_box.mood = "Diego_Quest"
			dialog_box._set_mood("Diego_Quest")
			dialog_box._pop_up()
		elif story == "story2":
			dialog_box.mood = "Gabriela_Quest"
			dialog_box._set_mood("Gabriela_Quest")
			dialog_box._pop_up()
