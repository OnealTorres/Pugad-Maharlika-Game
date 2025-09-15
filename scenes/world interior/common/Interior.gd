extends Node2D

var story2 = ["1"]
# Define list of NPC locations for interior scenes
var interior_npc = []
var quest_path_inside = ""
var load_quest_inside = ""
var playerbody = null
func _ready():
	Portals.set_is_inside(true)
	# Load player at the recent location
	GlobalMusic.set_music_inside()
	var location = Portals._get_recent_loc_value()
	var playerbody = preload("res://character/roam/PlayerBody.tscn").instance()
	playerbody.position = $YSort/Exit.position - Vector2(0, 128)
	$YSort.add_child(playerbody)
	print(Portals._get_recent_entrance())
	# Connect stair signals if present
	if has_node("YSort/Stairs"):
		$YSort/Stairs.connect("on_entered_stair", self, "_on_entered_stair")
	if has_node("YSort/Stairs2"):
		$YSort/Stairs2.connect("on_entered_stair", self, "_on_entered_stair")
	if has_node("YSort/Stairs3"):
		$YSort/Stairs3.connect("on_entered_stair", self, "_on_entered_stair")
	if has_node("YSort/Stairs4"):
		$YSort/Stairs4.connect("on_entered_stair", self, "_on_entered_stair")
	
	print("Quest Accepted: ", Tracker.get_is_quest_loaded())
	# Check if there's an active quest and it hasn't been loaded yet
	if Tracker.has_parameters() and  Tracker.get_is_quest_loaded():
		_load_current_quest()
		
	#For After quest 4 Completion
	var progress = Tracker.get_progress()
	var story = Tracker.get_current_story()
	var check_completed = int(progress.stories[story].completed)
	interior_npc = ["Bantay"]
	if check_completed >= 4 and Portals._get_recent_loc_key() in interior_npc:
		var path = "res://scenes/quest/Story1/Quest 4 Aftermat.tscn"
		var load_stage_inside = load(path).instance()
		$YSort.add_child(load_stage_inside)
	 
	# Check Progress and if the the quest is All Done
	if story == "story1" and check_completed == 6 and has_node("YSort/CptPedroZabala"):
		
		$YSort/CptPedroZabala.is_quiz = true
		
	if progress.stories.story1.quiz and has_node("YSort/CptPedroZabala"):
		$YSort/CptPedroZabala.queue_free()
		
func _load_current_quest():
	# Retrieve quest parameters from Tracker
	var parameters = Tracker.get_parameters()
	var current_quest = parameters.quest
	var current_story = parameters.story
	var quest_name = "Quest " + current_quest
	
	
	# Check if the current quest is 4, 5, or 6 from story1 and player is inside one of the interior NPC locations
	if current_quest == "4" and current_story == "story1" and Portals._get_recent_loc_key() == "Bantay":
		quest_path_inside = "res://scenes/quest/" + current_story + "/" + quest_name + " Inside.tscn"
		
		# Load and instance the interior qduest
		load_quest_inside = load(quest_path_inside).instance()
		$YSort.add_child(load_quest_inside)
		print("Loaded quest inside:", quest_path_inside)
	# Quest 5
	elif current_quest == "5" and current_story == "story1" and Portals._get_recent_loc_key() == "Santa Lucia":
		quest_path_inside = "res://scenes/quest/" + current_story + "/" + quest_name + " Inside.tscn"
		
		# Load and instance the interior qduest
		load_quest_inside = load(quest_path_inside).instance()	
		$YSort.add_child(load_quest_inside)
		print("Loaded quest inside:", quest_path_inside)
	#Quest 6
	elif current_quest == "6" and current_story == "story1" and Portals._get_recent_loc_key() == "Silang House":
		quest_path_inside = "res://scenes/quest/" + current_story + "/" + quest_name + " Inside.tscn"
		
		# Load and instance the interior qduest
		load_quest_inside = load(quest_path_inside).instance()
	
		$YSort.add_child(load_quest_inside)
		print("Loaded quest inside:", quest_path_inside)
	
	#Story 2 = Gabriela Silang quest
	elif current_quest == "1" and current_story == "story2" and Portals._get_recent_loc_key() == "Silang House" and not Tracker.get_not_endable_completed():
		quest_path_inside = "res://scenes/quest/" + current_story + "/" + quest_name + " Inside.tscn"
		Tracker.set_current_interactives({})
		Tracker.set_current_enemies({})
		# Load and instance the interior qduest
		load_quest_inside = load(quest_path_inside).instance()
		$YSort.add_child(load_quest_inside)
		print("Loaded quest inside:", quest_path_inside)
	
	elif current_quest == "2" and current_story == "story2" and Portals._get_recent_loc_key() == "Cabugao":
		quest_path_inside = "res://scenes/quest/" + current_story + "/" + quest_name + " Inside.tscn"
		
		# Load and instance the interior qduest
		load_quest_inside = load(quest_path_inside).instance()
		$YSort.add_child(load_quest_inside)
		print("Loaded quest inside:", quest_path_inside)
	
	elif current_quest == "4" and current_story == "story2" and Portals._get_recent_loc_key() == "Tinguian Mountains":
		quest_path_inside = "res://scenes/quest/" + current_story + "/" + quest_name + " Inside.tscn"
		Tracker.set_current_interactives({})
		# Load and instance the interior qduest
		load_quest_inside = load(quest_path_inside).instance()
		$YSort.add_child(load_quest_inside)
		print("Loaded quest inside:", quest_path_inside)

func _on_entered_stair(endpoint):
	# Move player to the endpoint when entering a stair
	print(endpoint)
	if has_node("YSort/PlayerBody"):
		$YSort/PlayerBody.position = get_node("Endpoint" + str(endpoint)).position
		$YSort/PlayerBody/screen_animation.stop()
		$YSort/PlayerBody/Camera2D.smoothing_enabled = false
		$YSort/PlayerBody/screen_animation.play("fadein")

	
