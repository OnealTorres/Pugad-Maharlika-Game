extends StaticBody2D

var is_quiz = false
#Quest Battle
var quest_enemies = ["Filipino Elites", "Spaniards", "Miguel Vicos", "Pedro Becbec", "Becbec Follower", "Manuel Urrutia"]
var is_engaged = false
export var is_fight = true
export (String , "up", "down", "left", "right") var player_pos = "down"
export (String, "stage1", "stage2", "stage3", "stage4", "stage5", "stage6", "stage7", "stage8", "stage9", "stage10", "stage11") var stage = null
export var record_pos = true
# Create a list of enemies that are possible to fiight
#var is_engaged = false
#Fighitng stage need a function that instances selected character and Enemy and stage 
#check the name if is_fighting on Tracker
#Tracker  Var Current_character , current_enemy, current_stage
#Save the Fighting Game Battle result? 
#Tracker is_player_fight_state = true put onto the tracker
#Return to diegoworld, check is_player_fight_state if true 
#SAve on tracker and save it on array the defeated NPC
#Add script that check defeated allies/enemy


func _ready():
	
	$AnimationPlayer.play(player_pos)
	
	# Preload and instance the Dpad scene
	var player_detector_instance = get_node("PlayerDetector")
	
	# Connect the custom signal to a method in this script
	player_detector_instance.connect("npc_move", self, "_on_player_entered")
	player_detector_instance.connect("npc_exited", self, "_on_player_exited")
	
	if has_node("InteractiveDialog"):
		$InteractiveDialog._pop_up()
	

func _enter_tree():
	$AnimationPlayer.play("storyfade_in")


func _on_player_entered(pos):
	Tracker._update_interacting(true)
	# Stores recent interaction with NPC
	Tracker._set_recent_interaction(name)
	# Handle the button press in the player script
	player_pos = pos
	$AnimationPlayer.play(pos)
	
	
	# Check if quest is already loaded and fighting stage is already set and if player enagaged
	if Tracker.get_is_quest_loaded() and stage != null and not is_engaged and is_fight:
		var current_name = name_formatter(name)
		if current_name in quest_enemies :
			Tracker.set_check_current_enemy(name)
			LoadStage.set_current_stage(stage)
			
			GlobalFighterSelection.set_selected_enemy_name(current_name)
			GlobalFighterSelection.set_selected_characters()
			
			if record_pos:
				Portals._set_recent_location(Portals._get_recent_loc_key(), $PlayerDetector.get_area_entered(),false)
			
			enter_fighting_mode()
	
	
			
	if Tracker.get_is_quest_loaded() and stage != null and not is_engaged and not is_fight:
		is_engaged = true
		var current_interactives = Tracker.get_current_interactives()
		current_interactives[name] = true
			
	if has_node("Notice") and is_engaged:
		$Notice.destroy_notice()
	
	if has_node("DialogueBox"):
		$DialogueBox._pop_up()
	
		
	if has_node("InteractiveDialog") and is_engaged or name == "Sebastian" or name == "Sebastian2":
		$InteractiveDialog._pop_out()
	# CHECK IF QUIZ IS TRUE CHANGE SCENE
	if is_quiz:
		get_tree().change_scene("res://interface/Quiz.tscn")
		
func enter_fighting_mode():
	print("Entering Fighting Mode with: ", name)
	get_tree().change_scene("res://scenes/fighting stage/fight stage.tscn")
	
func _on_player_exited():
	Tracker._update_interacting(false)
	
	if has_node("InteractiveDialog") and name == "Sebastian" or name == "Sebastian2":
		$InteractiveDialog._pop_up()
	
	if has_node("DialogueBox"):
		$DialogueBox._pop_out()

# Sets the player to disable fighting 
func set_is_engaged(value):
	print("is engaged is called")
	is_engaged = value

func get_is_engaged():
	return is_engaged
	
#sets the current stage for the player
func set_stage(value):
	stage = value

# Removes the number on the node
func name_formatter(input_string: String) -> String:
	var result_string = ""
	for i in input_string:
		if not i.is_valid_integer():
			result_string += i
	return result_string

