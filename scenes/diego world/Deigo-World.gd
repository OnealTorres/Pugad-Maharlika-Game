extends Node2D

var playerbody = null
var quest_camera = null
var tween = null
var timer = 0

func _ready():	
	
	if Tracker.get_is_quest_taken():
		GlobalMusic.set_music_quest()
	else:
		GlobalMusic.set_music_roam()
		
	Tracker.set_is_quest_loaded(false)
	# Create Playerbody as Instance
	playerbody = preload("res://character/roam/PlayerBody.tscn")
	playerbody = playerbody.instance()
	
	var town_areas = $TownAreas.get_children()
	for area in town_areas:
		area.connect("_on_town_entered", self, "_on_town_entered")
	
	var location = Tracker.get_progress().location[Tracker.get_current_story()]
	if !Portals._get_recent_entrance():
		Portals._reset_recent_entrance(location)
		playerbody.global_position = get_node("Positions").get_node(Portals._get_recent_loc_key()).position	
	else:
		
		playerbody.position = Portals._get_recent_entrance()
		
	$Ysort.add_child(playerbody)

	# Timer set up for camera panning
	# Set up Timer and Tween
	tween = Tween.new()
	add_child(tween)
	
func _on_town_entered(town_name):
	var progress = Tracker.get_progress()
	progress.location[Tracker.get_current_story()] = town_name
	Tracker.set_progress(progress)
	
	API.handle_put_request(false, "/game/progress/update", {"progressData" : Tracker.get_progress()} )
	
	Portals._reset_recent_entrance(town_name)
	$Ysort/PlayerBody._entered_town(town_name)

func _process(delta):
	Portals.set_is_inside(false)
	
	# Check if a quest is already accepted and ready to load
	if Tracker.has_parameters() and Tracker.is_quest_taken :
		
		# Get the Selected Quest Parameters
		var parameters = Tracker.get_parameters()
		var current_quest = parameters.quest
		var current_story = parameters.story
		
		var check_kalesa = Tracker._get_recent_interaction()
		if current_quest == "1" and current_story == "story2" and not Tracker.get_is_kalesa_interacted() and check_kalesa == "Kalesa":
			print("Check", check_kalesa)		
			Tracker.set_is_kalesa_interacted(true)
			if has_node("Ysort/PlayerBody"):
				$Ysort/PlayerBody/screen_animation.play("fadein")
				$Ysort/PlayerBody.global_position = get_node("Positions").get_node("Pidigan").position
		
		if not Tracker.get_is_quest_loaded():
			# Story 2 Quest Teleportation
			Tracker.set_is_quest_loaded(true)
			if current_story == "story2" and current_quest == "1" and not Tracker.get_scene_play():
				Tracker.set_scene_play(true)
				Portals._set_recent_location("Silang House", Vector2(5217, 3441))
				
			if current_story == "story2" and current_quest == "5" and not Tracker.get_scene_play():
				Tracker.set_scene_play(true)
				if has_node("Ysort/PlayerBody"):
					$Ysort/PlayerBody/screen_animation.play("fadein")
					$Ysort/PlayerBody.global_position = get_node("Positions").get_node("Tinguian Mountains").position
			
			elif current_story == "story2" and current_quest == "6" and not Tracker.get_scene_play():
				Tracker.set_scene_play(true)
				if has_node("Ysort/PlayerBody"):
					$Ysort/PlayerBody/screen_animation.play("fadein")
					$Ysort/PlayerBody.global_position = get_node("Positions").get_node("Vigan").position
			
			# Create a Path to the Diego World based on the current accepted quest
			var quest_name = "Quest " + current_quest
			var quest_path = "res://scenes/quest/" + current_story + "/" + quest_name + ".tscn"
			print("Quest Path: ", quest_path)
			#Load the Quest
			var load_quest = load(quest_path)
			
			if load_quest != null and quest_name !=  Tracker.get_prev_quest_completed():
				# Make it an instance
				var quest_instance = load_quest.instance()
				# Add it to the Ysort node
				$Ysort.add_child(quest_instance)

				var quest_camera = quest_instance.get_node("Camera2D")
				if quest_camera and not Tracker.get_scene_play():
					Tracker.set("quest_camera", quest_camera)
					quest_camera.current = true # Activate Quest Camera
					$Timer.start()
					
					if has_node("Ysort/PlayerBody"):
						$Ysort/PlayerBody/CanvasUI/TownAreaPopUp.visible = false

					# Tween the camera transition to player for 3 sec
					#yield(get_tree().create_timer(3.0), "timeout") 
					#Check if the Scene already played

					
#			else:
#				print("Error: Could Not Load quest scene from path: ", quest_path)
				
func switch_to_camera(target_camera: Camera2D):
	if target_camera:
		tween.interpolate_property(
			target_camera, "zoom", target_camera.zoom, Vector2(1,1), 1.0, Tween.TRANS_LINEAR, Tween.EASE_IN_OUT
		)
		tween.start()
		
		target_camera.current = true
		
func _on_timer_timeout():
	
	
	# Check if playerbody is properly instanced and switch to Player Camera
	if playerbody != null and playerbody.has_node("Camera2D"):
		var player_camera = playerbody.get_node("Camera2D")
		player_camera.current = true
		
		
	timer.stop()



func _on_Timer_timeout():
	timer += 1
	print("Timer ",timer)
	if timer >= 3:
		print("Time is up")
		if has_node("Ysort/PlayerBody"):
			$Ysort/PlayerBody/CanvasUI/TownAreaPopUp.visible = true
			
		$Timer.stop()
		Tracker.set_scene_play(true)
		switch_to_camera(playerbody.get_node("Camera2D"))
