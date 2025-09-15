extends Node2D

signal on_btnaction_pressed(action)

func _on_Action1_pressed():
	GlobalSoundEffects.sfx_play('click2')
	emit_signal("on_btnaction_pressed", "A")


func _on_Action2_pressed():
	GlobalSoundEffects.sfx_play('click2')
	emit_signal("on_btnaction_pressed", "B")


func _on_Action1_released():
	emit_signal("on_btnaction_pressed", "0")


func _on_Action2_released():
	emit_signal("on_btnaction_pressed", "0")
