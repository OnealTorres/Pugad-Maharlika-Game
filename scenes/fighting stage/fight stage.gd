extends Node2D

var health_bar_scene = preload("res://scenes/fighting stage/Top Icons/healthbar.tscn") # Preloads the health bar scene
var quest_parameter = Tracker.get_parameters() # Retrieves quest parameters from Tracker
var quest_data = {} # Dictionary to store quest data
var stage = "" # Stage placeholder variable
var back_button = null # Placeholder for the back button
var btn_press = null
var skill_press = null
var prev_skill_press = null
var match_ended = false # Flag to track if match has already ended

# Function to load quest data from a JSON file
func load_quest_data():
	# Json File Handling
	var file = File.new()
	if file.file_exists("res://json/Quest.txt"): # Checks if the quest file exists
		file.open("res://json/Quest.txt", File.READ) # Opens the file in read mode
		var json_string = file.get_as_text() # Reads the file content as a string
		file.close() # Closes the file
		# JSON parse
		var json_data = JSON.parse(json_string) # Parses the JSON string
		
		if json_data.error == OK: # Checks if parsing is successful
			quest_data = json_data.result # Stores parsed quest data
		else:
			print("Failed to parse JSON: ", json_data.error_string) # Print error if JSON parsing fails
	else:
		print("Non Existent File") # Print message if file doesn't exist

# Function called when the scene is ready
func _ready():
	GlobalMusic.set_music_fight()
	GlobalSoundEffects.sfx_play("fight")
	var dpad_instance = get_node("DpadFighting")

	dpad_instance.connect("button_pressed", self, "_on_dpad_button_pressed")

	dpad_instance.connect("skill_pressed", self, "_on_dpad_skill_pressed")
	$AnimationPlayer.play("FIGHT!")

	# Access the selected characters from the autoload script
	var selected_character_player = GlobalFighterSelection.selected_player # Gets the selected player
	var selected_character_player2 = GlobalFighterSelection.selected_player2 # Gets the selected second player
	
	# Instance and add the health bar
	var health_bar_instance = health_bar_scene.instance() # Instance the health bar scene
	add_child(health_bar_instance) # Add the health bar to the scene

	# Set up health bars
	GlobalHealth.player_health_bar = health_bar_instance.get_node("ProgressBar") # Set the player health bar
	GlobalHealth.enemy_health_bar = health_bar_instance.get_node("ProgressBar2") # Set the enemy health bar
	
	# Load and instance the selected characters
	var character_left_scene = load(selected_character_player) # Load left player scene
	var character_right_scene = load(selected_character_player2) # Load right player scene

	# Check if scenes are loaded properly
	if character_left_scene == null:
		print("Error: Failed to load scene at path: ", selected_character_player) # Print error if player 1 scene loading fails
		return
	if character_right_scene == null:
		print("Error: Failed to load scene at path: ", selected_character_player2) # Print error if player 2 scene loading fails
		return

	var character_left = character_left_scene.instance() # Instance the left character scene
	var character_right = character_right_scene.instance() # Instance the right character scene
	character_right.add_child(load("res://character/CharacterSignals/EnemyStateMachine.tscn").instance())
	
	# Get the positions from Position2D nodes
	var player_position = get_node("Player").position # Get the left player position from a Position2D node
	var player2_position = get_node("Player2").position # Get the right player position from a Position2D node
	
	# Set initial positions
	character_left.position = player_position # Set the left character position
	character_right.position = player2_position # Set the right character position
	
	# Add characters to the scene
	add_child(character_left) # Add left character to the scene
	add_child(character_right) # Add right character to the scene
	
	set_process(true) # Enable processing for _process()
	
#	# Create a temporary back button (until it's created by someone)
#	back_button = Button.new() # Create a new button
#	back_button.text = "Back to Realms" # Set the button text
#	back_button.rect_position = Vector2(500,500) # Position the button
#	back_button.connect("pressed", self, "_on_back_button_pressed") # Connect the button press to a function
#	add_child(back_button) # Add the button to the scene

# Process function that runs every frame
func _process(delta):
	check_match_status() # Continuously checks if the match has ended
	
# Function to check if the match is over based on health bars
func check_match_status():
	if match_ended:
		return # Exit if the match has already ended

	# Check if player's health is 0 or less
	if GlobalHealth.player_health_bar.value <= 0:
		match_ended = true
		API.handle_get_request(false, "/game/lose/update")
		yield(get_tree().create_timer(1.5), "timeout")
		$AnimationPlayer.play("Defeat")
		GlobalUiSoundEffects.sfx_play("defeat")
		end_match("enemy") # End the match with the enemy as the winner
		yield(get_tree().create_timer(2), "timeout")
		$Retry.visible = true
		$Retry/Result/Defeat.visible = true
		$Settings.visible = false
		
		if Tracker.get_is_history() :
			# Get the Selected Quest Parameters
			var parameters = Tracker.get_parameters()
			var current_quest = parameters.quest
			var current_story = parameters.story
			
			if current_quest == "6" and current_story == "story1" and Portals.get_is_inside():
				get_tree().change_scene("res://scenes/world interior/SilangHouse.tscn")
			
	elif GlobalHealth.enemy_health_bar.value <= 0:
		match_ended = true
		API.handle_get_request(false, "/game/win/update")
		yield(get_tree().create_timer(1.5), "timeout")
		$AnimationPlayer.play("Victory")
		GlobalUiSoundEffects.sfx_play("victory")
		end_match("player") # End the match with the player as the winner
		yield(get_tree().create_timer(2), "timeout")
		$Retry.visible = true
		$Retry/Result/Victory.visible = true
		$Settings.visible = false
		
		# Get the Selected Quest Parameters
		if  Tracker.get_is_history():
			# Get the Selected Quest Parameters
			var parameters = Tracker.get_parameters()
			var current_quest = parameters.quest
			var current_story = parameters.story
			
			if current_quest == "6" and current_story == "story1" and Portals.get_is_inside():
				get_tree().change_scene("res://scenes/world interior/SilangHouse.tscn")
			
func _on_dpad_button_pressed(button_pressed):
	(get_node(GlobalFighterSelection.get_selected_player_name())).dpad_btn_press(button_pressed)
	
	btn_press = button_pressed
	Tracker.set_btn_press(btn_press)
	
func _on_dpad_skill_pressed(skill_pressed):
	(get_node(GlobalFighterSelection.get_selected_player_name())).dpad_skill_press(skill_pressed)
		
	skill_press = skill_pressed
	Tracker.set_skill_press(skill_press)
	
	if skill_press == "a":
		Tracker.set_is_attacking(true)
		
	if skill_press == "b":
		Tracker.set_is_blocking(true)
	
	
# Function to end the match and handle the result
func end_match(winner):
	# Disable process delta to stop _process() from running
	set_process(false)
	
	# Display the winner and update quest status
	if winner == "player":
		Tracker.set_is_player_fight_state(true) # Update tracker if player won
	else:
		Tracker.set_is_player_fight_state(false) # Update tracker if enemy won

# This function handles the back button press
func _on_back_button_pressed():
	var health_bar_instance = health_bar_scene.instance() # Instance the health bar scene
	# Return to the roaming world
	print("Returning to roaming world")
	Tracker.set_is_player_fight_state(true) # Update tracker if player won
	if back_button != null:
		back_button.queue_free() # Remove the button
	GlobalHealth.player_health_bar = health_bar_instance.get_node("ProgressBar") # Reset player health bar
	GlobalHealth.enemy_health_bar = health_bar_instance.get_node("ProgressBar2") # Reset enemy health bar
	get_tree().change_scene("res://scenes/diego world/Deigo-World.tscn") # Change to the roaming world scene


func _on_AnimationPlayer_animation_finished(anim_name):
	pass
