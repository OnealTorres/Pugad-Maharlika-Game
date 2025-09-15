extends Node

var state = false

signal on_btnsettings_pressed(state)

func _ready():
	var volume = GlobalMusic.volume_db
	print(volume)
	$"Popup/NinePatchRect/Music Volume/MusicVol".text = str((volume + 50)*2)
	var sfxvolume = GlobalSoundEffects.volume_db
	print(sfxvolume)
	$"Popup/NinePatchRect/Effects Volume/EffectVol".text = str((sfxvolume + 50)*2)

func _on_Music_Down_pressed():
	GlobalSoundEffects.sfx_play('click')
	GlobalMusic.music_down()
	update_volume()

func _on_Music_Up_pressed():
	GlobalSoundEffects.sfx_play('click')
	GlobalMusic.music_up()
	update_volume()

func _on_Effects_Down_pressed():
	GlobalSoundEffects.sfx_play('click')
	GlobalSoundEffects.sfx_down()
	update_volume()

func _on_Effects_Up_pressed():
	GlobalSoundEffects.sfx_play('click')
	GlobalSoundEffects.sfx_up()
	update_volume()

func update_volume():
	var volume = GlobalMusic.volume_db
	$"Popup/NinePatchRect/Music Volume/MusicVol".text = str((volume + 50)*2)
	var sfxvolume = GlobalSoundEffects.volume_db
	$"Popup/NinePatchRect/Effects Volume/EffectVol".text = str((sfxvolume + 50)*2)

func _on_Continue_pressed():
	GlobalSoundEffects.sfx_play('click')
	Engine.time_scale = 1
	GlobalFighterSelection.set_is_skin_on(false)
	state = !state
	get_tree().paused = false
	$Popup.visible = state

func _on_Main_Menu_pressed():
	GlobalSoundEffects.sfx_play('click')
	Engine.time_scale = 1
	GlobalFighterSelection.set_is_skin_on(false)
	state = !state
	get_tree().paused = false
	$Popup.visible = state
	GlobalMusic.set_music_main()
	Tracker.reset_quest()
	Tracker.set_current_quest({})
	Portals._reset_recent_entrance(Portals._get_recent_loc_key())
	get_tree().change_scene("res://interface/Menu.tscn")

func _on_TextureButton_pressed():
	GlobalSoundEffects.sfx_play('click')
	state = !state
	$Popup.visible = state
	# Ensure music and sound effects are not paused
	GlobalMusic.stream_paused = false
	GlobalSoundEffects.stream_paused = false
	
func show_settings():
	state = !state
	$Popup.visible = state
	
	# Ensure music and sound effects are not paused
	GlobalMusic.stream_paused = false
	GlobalSoundEffects.stream_paused = false


func _on_Logout_pressed():
	GlobalSoundEffects.sfx_play('click')
	API.handle_put_request(true, "/auth/logout", {})
	get_tree().change_scene("res://interface/Login.tscn")
