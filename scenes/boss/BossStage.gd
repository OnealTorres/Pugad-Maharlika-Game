extends Node2D
var time = 0
var rng = RandomNumberGenerator.new()
var levels = [80, 110, 140]
var time_max = 180
var starting = 20
var is_game_stopped = false
var is_double = false

func _ready():
	GlobalMusic.set_music_boss()
	rng.randomize()
	Tracker.reset_boss()
	$Spawner.start()

func _on_Spawner_timeout():
	time +=1
	var mob_type = 1
	var speed = 0
	
	$UI/Progress/lbltimeleft.text = (str(time_max - time))
	$UI/Progress.value = (float(time)/float(time_max)) * 100
	
	if time <= starting:
		speed = levels[0]
	elif time < time_max/2:
		is_double = true
		speed = levels[1]
	elif time >= time_max/2:
		speed = levels[2]
		if rng.randi_range( 1, 2) == 2:
			mob_type = 2 
	else:
		speed = levels[0]
	
	if is_double:
		add_mob(1,7,speed,mob_type)
		add_mob(8,15,speed,mob_type)
	else:
		add_mob(1,15,speed,mob_type)
		
func add_mob(min_range, max_range, speed, mob_type):
	var location = get_node("Positions/Position2D"+ str(rng.randi_range( 1, 15)))
	var mob = load("res://character/boss/Mob.tscn").instance()
	mob.set_mob(speed,mob_type)
	mob.position = location.global_position
	$YSort.add_child(mob)
	
func _process(delta):
	if not is_game_stopped:
		if Tracker.get_boss_heart() == 2:
			$UI/Heart3.visible = false
		elif Tracker.get_boss_heart() == 1:
			$UI/Heart2.visible = false
		elif Tracker.get_boss_heart() <= 0:
			is_game_stopped = true
			$Spawner.stop()
			$UI/Heart1.visible = false
			$BossSummaryContainer.set_story_failed()
			$BossSummaryContainer.visible = true
			
		if time >= time_max:
			is_game_stopped = true
			var game_data = DataStorage.get_game_data()
			
	#		if not game_data.stories.story1.boss:
	#			game_data.stories.story1.boss = true
	#			API.handle_put_request(false,"/game/progress/update", game_data)
			Portals.reset_location()
			$Spawner.stop()
			$BossSummaryContainer.set_story_completed()
			$BossSummaryContainer.visible = true
		
		$UI/ScoreContainer/lblscore.text = str(Tracker.get_boss_score())

	
	
	
