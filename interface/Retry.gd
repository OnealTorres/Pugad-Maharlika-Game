extends Node

var state = false

func _ready():
	return

func _on_Continue_pressed():
	GlobalSoundEffects.sfx_play('click')
	if Tracker.get_is_history():
		get_tree().change_scene("res://scenes/diego world/Deigo-World.tscn")
	else:
		get_tree().change_scene("res://interface/Arcade.tscn")

func _on_Main_Menu_pressed():
	GlobalSoundEffects.sfx_play('click')
	state = !state
	get_tree().paused = false
	$Popup.visible = state
	get_tree().change_scene("res://interface/Menu.tscn")

func _on_TextureButton_pressed():
	GlobalSoundEffects.sfx_play('click')
	state = !state
	get_tree().paused = true
	$Popup.visible = state
