extends NinePatchRect

var player_score = null
func _set_summary(max_score, score, time, is_success):
	$NinePatchRect/lbltimetaken.text = time
	$NinePatchRect/lblscore.text = str(score)
	player_score = score
	#temporary no calculation of score to show equivalent stars
	if score == 0:
		pass
		$NinePatchRect/Zero.visible = true
	elif score <4:
		$NinePatchRect/StarsContainer/star1.play("bright")
		$NinePatchRect/Zero.visible = true
	elif score < 7:
		$NinePatchRect/StarsContainer/star1.play("bright")
		$NinePatchRect/StarsContainer/star2.play("bright")
		$NinePatchRect/Half.visible = true
	else:
		$NinePatchRect/StarsContainer/star1.play("bright")
		$NinePatchRect/StarsContainer/star2.play("bright")
		$NinePatchRect/StarsContainer/star3.play("bright")
		$NinePatchRect/Unlocked.visible = true
		var progress = Tracker.get_progress()
		progress.stories.story1.quiz = true
		Tracker.set_progress(progress)
		API.handle_put_request(false, "/game/progress/update", {"progressData" : Tracker.get_progress()} )
		
func _on_btncontinue_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://scenes/diego world/Deigo-World.tscn")

func _on_btnretry_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Quiz.tscn")


