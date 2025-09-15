extends NinePatchRect

var is_played = false

func set_story_completed():
	if not is_played:
		is_played = true
		$AnimationPlayer.play("pop_up")
	$NinePatchRect/StarsContainer/imgcharacterprofile.visible = true
	$TextureRect/lblsummarytitle.text = "Congratulations"
	$NinePatchRect/StarsContainer/NinePatchRect2/lblcharactername.text = "Gabriela Silang"
	$NinePatchRect/Praise.visible = true
	$btncontinue.visible = true
	var progress = Tracker.get_progress()
	progress.stories.story1.boss = true
	Tracker.set_progress(progress)
	API.handle_put_request(false, "/game/progress/update", {"progressData" : Tracker.get_progress()} )
	
#code to update player data
func set_story_failed():
	if not is_played:
		is_played = true
		$AnimationPlayer.play("pop_up")
		
	$NinePatchRect/StarsContainer/imgskull.visible = true
	$NinePatchRect/Defeated.visible = true
	$LoseButtons.visible = true

func _on_btncontinue_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")

func _on_btnretry_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://scenes/boss/BossStage.tscn")

func _on_btngiveup_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")
