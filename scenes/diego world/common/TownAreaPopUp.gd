extends Node2D

func _play_town_popup(name):
	$TextureRect/HBoxContainer/lblname.text = name
	$AnimationPlayer.play("entered")
