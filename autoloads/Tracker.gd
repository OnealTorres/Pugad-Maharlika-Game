extends Node

# Scene Holder
var is_on_story = false
var is_offer_shown = false

# Player interaction
var is_interacting = false
var recent_interaction = null
var http_request: HTTPRequest

# Notification system for quests or events
var current_notification = null

# Boss stage variables
var boss_score = 0
var boss_heart = 3

# Quest tracking variables
var interact = ""
var parameters = {}
var is_quest_taken = false # Checks if player has accepted the quest
var is_quest_loaded = true
var quest_completed = false
var current_story = "story1"
#get_current_story()
var current_quest = ""
var scene_play = true
var progress = {
	"stories": {
		"story1": { "completed": "6", "quiz": true, "boss": false},
		"story2": { "completed": "5", "quiz": false, "boss": false },
	  },
	"skins": [],
	"characters": [{"1": "Diego Silang"},],# Unlocked Characters
} # Iterate and count the quest completed / Temporary Simulation

var is_history = false

var not_endable_completed = false
var  is_kalesa_interacted = false
var prev_quest_completed = null

# Quest fighting mechanics
var is_fighting = false
var check_current_player = null
var check_current_enemy = null
var is_player_fight_state = false
var current_enemies = {}
var current_interactives = {}
var fight_stage = null

# Quiz setup flag
var is_quiz_taken = false

# Music and sound level controls
var current_music = null
var music_level = 100
var sfx_level = 100

#fighting variable
var skill_press = "0"
var btn_press = "0"
var is_attacking = false
var is_blocking = false

func set_is_offer_shown(value):
	is_offer_shown = value

func get_is_offer_shown():
	return is_offer_shown

# Set the current background music for the game
func set_current_music(value):
	current_music = value

# Get the current background music for the game
func get_current_music():
	return current_music

# Set the volume level for background music
func set_music_level(value):
	music_level = value

# Get the volume level for background music
func get_sfx_level():
	return music_level

# Set the volume level for sound effects
func set_sfx_level(value):
	sfx_level = value

# Get the volume level for sound effects
func get_music_level():
	return music_level

# Set the current story being played
func set_current_story(value):
	current_story = value

# Get the current story being played
func get_current_story():
	return current_story

# Set the current quest being played
func set_current_quest(value):
	current_quest = value

# Get the current quest being played
func get_current_quest():
	return current_quest

# Set the Quest COmpleted value
func set_quest_completed(value):
	quest_completed = value
# Get Quesst Completed
func get_quest_completed():
	return quest_completed

# Set the number checking if quest is completed +1 if quest completed
func set_progress(value):
	progress = value

func get_progress():
	return progress

func set_not_endable_completed(value):
	not_endable_completed = value

func get_not_endable_completed():
	return not_endable_completed

# Get the current score in the boss stage
func get_boss_score():
	return boss_score

# Increase the boss score when certain conditions are met
func set_boss_score():
	boss_score += 1

# Get the remaining hearts in the boss stage
func get_boss_heart():
	return boss_heart

# Decrease the player's heart count in the boss stage
func set_boss_heart():
	boss_heart -= 1

# Reset the boss stage values (score and hearts)
func reset_boss():
	boss_score = 0
	boss_heart = 3

# Notification system functions
# Get the current notification displayed
func get_current_notification():
	return current_notification

# Set the current notification to display
func set_current_notification(id):
	current_notification = id

# NPC interaction functions
# Toggle the player's interaction state
func _update_interacting(value):
	is_interacting = value

# Set the most recent NPC the player has interacted with
func _set_recent_interaction(npc):
	recent_interaction = npc

# Get the most recent NPC the player has interacted with
func _get_recent_interaction():
	return recent_interaction

# Check if the player is currently interacting with an NPC
func _is_interacting():
	return is_interacting

# Quest system functions
# Set the quest or narration parameters based on the selected quest
func set_parameters(story: String, quest: String):
	parameters.story = story
	parameters.quest = quest
	print("Tracker Parameter set: Story = ", story, "Quest = ", quest)

# Get the current parameters for the active quest
func get_parameters():
	return parameters

# Check if quest parameters have been correctly set
func has_parameters() -> bool:
	return parameters.has("story") and parameters.has("quest")

# Check if the current quest is loaded
func get_is_quest_loaded():
	return is_quest_loaded

# Set the loaded state for the current quest
func set_is_quest_loaded(is_loaded):
	is_quest_loaded = is_loaded

# Scene management functions for quests
# Check if a scene is playing (during a quest)
func is_scene_play(): 
	return scene_play

# Set the state of whether a quest scene is playing
func set_scene_play(played):
	scene_play = played

func set_prev_quest_completed(value):
	prev_quest_completed = value

func get_prev_quest_completed():
	return prev_quest_completed
	
# Get the state of whether a quest scene is playing
func get_scene_play():
	return scene_play

# Fighting system functions
# Set the combat state (whether the player is fighting)
func set_is_fighting(combat):
	is_fighting = combat

# Get the combat state
func get_is_fighting():
	return is_fighting

# Set the player currently in combat (for quest interactions)
func set_check_current_player(story_player):
	check_current_player = story_player

# Get the player currently in combat
func get_check_current_player():
	return check_current_player

# Set the enemy currently in combat (for quest interactions)
func set_check_current_enemy(quest_enemy):
	check_current_enemy = quest_enemy

# Get the enemy currently in combat
func get_check_current_enemy():
	return check_current_enemy

# Set the player's combat state (whether the player is in a fight)
func set_is_player_fight_state(state):
	is_player_fight_state = state

# Get the player's combat state
func get_is_player_fight_state():
	return is_player_fight_state

# Set the list of current enemies for a quest fight
func set_current_enemies(enemies):
	current_enemies = enemies

# Get the list of current enemies for a quest fight
func get_current_enemies():
	return current_enemies

# Set the list of current enemies for a quest interactives
func set_current_interactives(interactives):
	current_interactives = interactives

# Get the list of current enemies for a quest interactives
func get_current_interactives():
	return current_interactives

func set_is_kalesa_interacted(value):
	is_kalesa_interacted = value

func get_is_kalesa_interacted():
	return is_kalesa_interacted

# Set whether a quest has been taken by the player
func set_is_quest_taken(taken):
	is_quest_taken = taken

# Get the state of whether a quest has been taken
func get_is_quest_taken():
	return is_quest_taken

# Set whether a quiz has been taken in the quest
func set_is_quiz_taken(quiz):
	is_quiz_taken = quiz

# Get the state of whether a quiz has been taken
func get_set_is_quiz_taken():
	return is_quiz_taken

# Reset the quest state after completion or failure
func reset_quest():
	check_current_enemy =null
	is_player_fight_state = false
	current_enemies = {}
	current_interactives = {}
	is_quest_taken = false
	scene_play = false
	not_endable_completed = false
	is_kalesa_interacted =  false
	prev_quest_completed = null
	
	##quest_completed = false
	#current_quest = {}

func set_is_history(value):
	is_history = value

func get_is_history():
	return is_history
#fighting scene setters and getters
func get_skill_press():
	return skill_press
	
func set_skill_press(value):
	skill_press = value

func get_btn_press():
	return btn_press

func set_btn_press(value):
	btn_press = value

func set_is_attacking(value):
	is_attacking = value

func get_is_attacking():
	return is_attacking

func set_is_blocking(value):
	is_blocking = value

func get_is_blocking():
	return is_blocking

func set_is_on_story(value):
	is_on_story = value

func get_is_on_story():
	return is_on_story
