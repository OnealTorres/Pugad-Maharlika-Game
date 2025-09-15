extends NinePatchRect


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
signal pop_up_closed(state)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func _on_btninfo_pressed():
	pass
	# Function must be connected to Recent quest that player has taken, must view quest list

func _update_progress():
	#update progress in server
	pass

func show_quest_completion():
	var quest = Tracker.get_current_quest()
	$NinePatchRect/StarsContainer/lblquest_name.text = quest.title
	var enemies = quest.objectives.enemies
	var quest_objectives = "Talk or defeat"
	
	for enemy in enemies:
		quest_objectives += " ("+str(enemies[enemy])+")"+enemy+" "
	
	$NinePatchRect/lbllist_objectives.text = quest_objectives
	$NinePatchRect/Reward/lblreward_amount.text = str(quest.reward)
	

#	print(quest_completed)
	
	var progress = Tracker.get_progress()
	var parameters = Tracker.get_parameters()
	var current_story = Tracker.get_current_story()
	var account = DataStorage.get_account()
	
	var current_quest = int(parameters.quest)
	var completed_count = int(progress.stories[current_story].completed)
	if current_quest > completed_count:
		progress.stories[current_story].completed = current_quest
		Tracker.set_progress(progress)
	var quest_reward = quest.reward
	
	account.gold = str(int(account.gold) + int(quest_reward)) 
	
	Tracker.set_progress(progress)
	
	API.handle_put_request(false, "/game/progress/update", {"progressData" : Tracker.get_progress()} )
	API.handle_put_request(false, "/game/gold/update",{"amount": DataStorage.account.gold})

	visible = true
	Tracker.reset_quest()
	Tracker.set_parameters(current_story, "")	
	print("Progress Check: ",Tracker.get_progress())
	
func _on_btncontinue_pressed():
	GlobalSoundEffects.sfx_play('click')
	var is_visible = false
	$".".visible = is_visible
	emit_signal("pop_up_closed")
