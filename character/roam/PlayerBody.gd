extends KinematicBody2D

var speed = 200
var velocity = Vector2()
var latest = "walk_down"
var btn_press = "0"
var checkpoint = null
var action_pressed = "0"
var is_movement_allowed = false
var story = ""
var quest = ""
var gold = 0

# Quest 
var quest_status = false
var prev_quest_status = false
var current_ui_pressed = null
var character_name = "diego"

func _physics_process(delta):
		
	handle_input(delta)
	
func _ready():
	if Tracker.get_current_story() == "story1":
		$Sprite.texture = load("res://assets/image/character/roam/diego.png")
		GlobalFighterSelection.set_selected_player_name("Diego Silang")
		$CanvasUI/CharacterEmotionPanel/namebanner/lblcharname.text = "Diego Silang"
		character_name = "diego"
		
		
	elif Tracker.get_current_story() == "story2":
		$Sprite.texture = load("res://assets/image/character/roam/gabriela.png")	
		GlobalFighterSelection.set_selected_player_name("Gabriela Silang")
		$CanvasUI/CharacterEmotionPanel/namebanner/lblcharname.text = "Gabriela Silang"
		character_name = "gabriela"
		
	if DataStorage.get_role() == "P":
		$CanvasUI/CheckpointContainer.visible = false
	
	#$Sprite.texture = load("res://assets/image/character/roam/gabriela.png")
	$animation.play("walk_down_idle")
	$screen_animation.play("fadein")
	if has_node("CanvasUI"):
		# Preload and instance the Dpad, Map and Action scene
		var dpad_instance = get_node("CanvasUI/Dpad")
		var action_instance = get_node("CanvasUI/ActionButtons")

		var quest_instance = get_node("CanvasUI/Quest_list")
		var quest_completion_instance = get_node("CanvasUI/QuestCompletion")

		checkpoint = $CanvasUI/CheckpointContainer/Checkpoints
		# Connect the Dpad's custom signal to a method in this script
		$CanvasUI/Map.connect("map_toggled", self, "_on_map_toggled")
		quest_instance.connect("pop_up_closed", self, "_on_pop_up_closed")
		dpad_instance.connect("button_pressed", self, "_on_dpad_button_pressed")
		action_instance.connect("on_btnaction_pressed", self, "_on_action_button_pressed")
		quest_completion_instance.connect("pop_up_closed", self, "_on_pop_up_closed")

		# Check and Update the quest UI every frame
		$CanvasUI/QuestContainer/QuestNotification._ready()

		if Tracker.has_parameters():
			quest_status = true
		else:
			quest_status = false

func _process(delta):
	
	check_quest_status()
	check_quest_completion()
	
	var account = DataStorage.get_account()
	if gold !=int(account.gold):
		gold = int(account.gold)
		$CanvasUI/CharacterEmotionPanel/namebanner/lblgold.text = str(gold)
	
	var recent_interaction = Tracker._get_recent_interaction()
	if Tracker._is_interacting() and recent_interaction != null:
		$CanvasUI/CharacterEmotionPanel/CharacterEmotion.animation = character_name+"_smile"
	elif not Tracker._is_interacting() and not Tracker.get_is_quest_taken() :
		$CanvasUI/CharacterEmotionPanel/CharacterEmotion.animation = character_name+"_normal"
	
	if quest_status and not prev_quest_status:
		prev_quest_status = quest_status
		
		# Retrieve story and quest from tracker
		var parameters = Tracker.get_parameters()
		story = parameters.story
		quest = parameters.quest
		print("Presisting quest: Story = ", story , "Quest = ", quest)
		
	
# Make the visibility True 
func _on_pop_up_closed():
	_movement_allowed(true)
	print("Pop up Toggeld")
func handle_input(_delta):
	velocity = Vector2()
	
	#Changed player position when using teleportation cheat
	if checkpoint and checkpoint._loc_changed():
		position = checkpoint._get_location()
		checkpoint._reset()
	
	if Input.is_action_pressed("ui_shift") or action_pressed == "B":
		speed = 400
		$animation.playback_speed = 2 
		
	else:
		speed = 200
		$animation.playback_speed = 1
		
	if Input.is_action_pressed("ui_up") or btn_press == "u":
		$animation.play("walk_up")
		latest = "walk_up"
		velocity.y -= 1
		
	elif Input.is_action_pressed("ui_down") or btn_press == "d":
		$animation.play("walk_down")
		velocity.y += 1
		latest = "walk_down"
		
	elif Input.is_action_pressed("ui_left") or btn_press == "l":
		$animation.play("walk_left")
		$Sprite.flip_h = false
		velocity.x -= 1
		latest = "walk_left"
		
	elif Input.is_action_pressed("ui_right") or btn_press == "r":
		$animation.play("walk_left")
		$Sprite.flip_h = true
		velocity.x += 1
		latest = "walk_left"
		
	elif btn_press == "0":
		$animation.play(latest+"_idle")
		
	velocity.normalized()
	move_and_slide(velocity * speed)

func _on_dpad_button_pressed(button_pressed):
	# Handle the button press in the player script
	btn_press = button_pressed
	
	
func _on_action_button_pressed(action):
	action_pressed = action
	var dpad_instance = get_node("CanvasUI/Dpad")
	var action_instance = get_node("CanvasUI/ActionButtons")
	
	var recent_interaction = Tracker._get_recent_interaction()
	
	if action_pressed == "A" and Tracker._is_interacting() and recent_interaction != null:
		
		if recent_interaction == "Sebastian" or recent_interaction == "Sebastian2":
			# Hides Dpad and action Buttons
			_movement_allowed(false)
			$CanvasUI/Quest_list.show()	
			
#	elif action_pressed == "A" and Tracker._is_interacting() and Tracker._get_recent_interaction() == "Spaniards":
#		get_tree().change_scene("res://interface/StageSelection.tscn")

func set_emotion_angry():
	$CanvasUI/CharacterEmotionPanel/CharacterEmotion.animation = character_name+"_angry"

func set_emotion_normal():
	$CanvasUI/CharacterEmotionPanel/CharacterEmotion.animation = character_name+"_normal"

func _movement_allowed(state):
	var dpad_instance = get_node("CanvasUI/Dpad")
	var action_instance = get_node("CanvasUI/ActionButtons")
	var characteremotion_instance = get_node("CanvasUI/CharacterEmotionPanel")
	var tp_instance = get_node("CanvasUI/CheckpointContainer/Checkpoints/btnTP")
	if state:
		print("Showing UI elements")
		dpad_instance.visible = true	
		action_instance.visible = true
		characteremotion_instance.visible = true
		tp_instance.visible = true
		
		$CanvasUI/Map/btnmap.visible = true
		$CanvasUI/QuestContainer/QuestNotification/btnquest.visible = true
		
		
	else:
		print("Hiding UI elements")
		dpad_instance.visible = false
		action_instance.visible  = false
		characteremotion_instance.visible = false
		tp_instance.visible = false
		$CanvasUI/Map/btnmap.visible = true
		$CanvasUI/QuestContainer/QuestNotification/btnquest.visible = false

	
func _entered_town(town_name):
	$CanvasUI/TownAreaPopUp._play_town_popup(town_name)
	
func check_quest_status():

	if Tracker.has_parameters() and not quest_status:
		quest_status = true
		$CanvasUI/CharacterEmotionPanel/CharacterEmotion.animation = character_name+"_normal"
		var parameters = Tracker.get_parameters()
		var story = parameters.story
		var quest = parameters.quest
		$CanvasUI/Quest_list._show_quest()
	
	elif not Tracker.has_parameters() and quest_status and Tracker.get_is_quest_taken():
		quest_status = false
		$CanvasUI/Quest_list._hide_quest()
	
	if quest_status and Tracker.get_is_quest_taken():
		$CanvasUI/CharacterEmotionPanel/CharacterEmotion.animation = character_name+"_angry"
		
	# Update the Prev_status
	prev_quest_status = quest_status

func check_quest_completion():
	if Tracker.get_quest_completed():
		_movement_allowed(false)
		$CanvasUI/QuestCompletion.show_quest_completion()
		$CanvasUI/QuestContainer/QuestNotification.quest_progress()
		Tracker.set_quest_completed(false)	
		
func _on_collision_with_npc(npc):
	if npc.has_method("on_player_entered"):
		npc._on_player_entered(self)
