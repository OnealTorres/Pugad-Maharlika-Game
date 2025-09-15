extends Node2D

func _ready():
	$AnimatedSprite.flip_h = true
	$AnimatedSprite.play(GlobalFighterSelection.selected_player_name)
	$AnimatedSprite2.play(GlobalFighterSelection.selected_enemy_name)
	if GlobalFighterSelection.selected_enemy_name == GlobalFighterSelection.selected_player_name:
		$AnimatedSprite2.modulate = Color(0.5, 0.5, 1, 1)
