extends YSort
var quest_interactive = ["Spanish Priest", "Fishermen", "Town Person", "Bystander", "GabrielaSilang", "Don Diego Aldais",  "Sebastian Andaya", "Tingguan Warrior", "Filipino Archer", "Silang Force", "Captain Brereton", "Diego Silang", "Kalesa", "PedroBecbec", "MiguelVicos", "Nicolas Cariño", "Tribe Leader"]
var quest_enemies = ["Filipino Elites", "Spaniards", "Miguel Vicos", "Pedro Becbec", "Becbec Follower", "Manuel Urrutia"]
export (String, "stage1", "stage2", "stage3", "stage4", "stage5", "stage6", "stage7", "stage8", "stage9", "stage10", "stage11") var stage = "stage1"
export var is_endable = true
var enemy_nodes =[]
var story = null
var quest_data = {}
var enemy_hidden = false
var is_interactive_completed = false
var init_enemies = false 

func _process(delta):
	
	if Tracker.get_current_interactives() and not is_interactive_completed:
		var current_interactives = Tracker.get_current_interactives()
		var is_completed = true
		
			
		for interactive in current_interactives:
			if not current_interactives[interactive]:
				is_completed = false
		
	

		if is_completed and enemy_hidden:
			is_interactive_completed = true
			_show_enemies(Tracker.get_current_enemies())
		
		if not is_completed and not enemy_hidden:
			_hide_enemies(Tracker.get_current_enemies())
	
			
	if story:
		var is_completed = true
		var enemies = Tracker.get_current_enemies()
		var interactives = Tracker.get_current_interactives()
		
		if enemies:
			#checks if all enemies are all defeated
			for enemy in enemies:
				if not enemies[enemy]:#checks if current enemy is defeated
					is_completed = false
					break
				
		if interactives:
			#checks if all interactives are all interacted
			for interactive in interactives:
				if not interactives[interactive]:#checks if current npc is interacted
					is_completed = false
					break
				
		# Checks if all requirements are fulfilled
		if is_completed and is_endable:
			Tracker.set_quest_completed(true)
			Tracker.reset_quest()
			queue_free()


			
		elif is_completed and not is_endable:
			 #_hide_enemies(enemies)
			Tracker.set_current_interactives({})
			Tracker.set_current_enemies({})
			Tracker.set_not_endable_completed(true)
			Tracker.set_prev_quest_completed(name)
			
			# Create a Timer instance, set wait time, and start it
			var timer = Timer.new()
			timer.wait_time = 3
			timer.one_shot = true
			add_child(timer)  # Temporarily add it to the scene tree
			timer.start()

			# Yield until the timer times out, then free it
			yield(timer, "timeout")
			timer.queue_free()  # Remove the timer after use
			
			queue_free()

# Called when the node enters the scene tree for the first time.
func _ready():
	print(Tracker.get_current_interactives(), Tracker.get_current_enemies())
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
	
	#record the defeated enemies and check if quest objective are completed
	var current_story =(Tracker.get_parameters())["story"]
	var current_quest = (Tracker.get_parameters())["quest"]
	
	story = quest_data[current_story][current_quest]
	Tracker.set_current_quest(story)
	
	#gets children of current parent
	var children = get_children()
	
	var index = 0 
	var enemies = {}
	var interactives = {}
	for child in children:#itirates through children
		var child_name  = name_formatter(child.name)
		
		if index != 0 and child_name in quest_enemies:
			var cur_child = child.set_stage(stage)#sets the stage for each child
			if not Tracker.get_current_enemies():
				enemies[child.name] = false
				
		if index != 0 and child_name in quest_interactive:
			var cur_child = child.set_stage(stage)#sets the stage for each child
			if not Tracker.get_current_interactives():
				interactives[child.name] = false
				
		index +=1

	if not Tracker.get_current_enemies():
		Tracker.set_current_enemies(enemies)#initialized the current enemies
	
	if not Tracker.get_current_interactives():
		Tracker.set_current_interactives(interactives)#initialized the current interactives
		
	if not Tracker.get_current_interactives() and Tracker.get_current_enemies():
		is_interactive_completed = true
		enemy_hidden = false

	if Tracker.get_current_interactives():
		enemies = Tracker.get_current_enemies()
		var current_interactives = Tracker.get_current_interactives()
		var is_completed = true
		
		for interactive in current_interactives:
			if not current_interactives[interactive]:
				is_completed = false
				break
		
		if not is_completed:
			_hide_enemies(enemies)
		else:
			_show_enemies(enemies)
	
	if Tracker.get_current_enemies() or Tracker.get_current_interactives(): #if current enemies are loaded
		var notice = load("res://npc/story/dialogue/Notice.tscn")
		interactives = Tracker.get_current_interactives()
		quest_enemies =  Tracker.get_current_enemies()
		enemies = Tracker.get_current_enemies()
		
	
		for child in children:#itirates through children for enemies and interactives
			
			var child_name  = name_formatter(child.name)
		#	print(child_name,  child_name in interactives)
			#checks if child is in the interactive then if defeated then set it to engaged
			if index != 0 and child_name in interactives:
				var new_notice = notice.instance()
				new_notice.set_type("question")
				
				if interactives[child.name]:
					child.set_is_engaged(true)#set each child to engaged
					
					
				else:
					child.add_child(new_notice)
				
				if  "Don Diego Aldais" in interactives:
					new_notice.set_type("letter")
					child.add_child(new_notice)
				
				
			#checks if child is in the enemies then if defeated then set it to engaged
			if index != 0 and child_name in quest_enemies:
				var new_notice = notice.instance()
				new_notice.set_type("exclamation")
				
				if enemies[child.name]:
					child.set_is_engaged(true)#set each child to engaged
				else:
					child.add_child(new_notice)
		
			
				
			index +=1
		
		#checks if player has an enemy fought then set it to engaged
		if Tracker.get_current_enemies() and Tracker.get_check_current_enemy() and not (Tracker.get_current_enemies())[Tracker.get_check_current_enemy()]:
			if Tracker.get_is_player_fight_state():#checks if player defeated enemy
				(get_node(Tracker.get_check_current_enemy())).get_node("Notice").queue_free()
				
				(get_node(Tracker.get_check_current_enemy())).set_is_engaged(true)
				enemies[Tracker.get_check_current_enemy()] = true
				Tracker.set_current_enemies(enemies)
				
			#reset current enemy, fighting state
			Tracker.set_check_current_enemy(null)
			Tracker.set_is_player_fight_state(false)
			

func _hide_enemies(enemies):
	enemy_hidden = true
	for enemy in enemies:
		var enemy_instance = get_node(enemy)
		enemy_nodes.append(enemy_instance)
		remove_child(enemy_instance)
		#enemy_instance.visible = false
		
	

func _show_enemies(enemies):
	enemy_hidden = false
	for enemy in enemy_nodes:
		#var enemy_instance = get_node(enemy)
		add_child(enemy)
		#enemy_instance.visible = true


# Removes the number on the node
func name_formatter(input_string: String) -> String:
	
	var result_string = ""
	for i in input_string:
		if not i.is_valid_integer():
			result_string += i
	return result_string
