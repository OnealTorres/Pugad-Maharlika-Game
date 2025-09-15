extends Control

func show_offer(img_path):
	$NinePatchRect/Offerimg.texture = load(img_path)
	
func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	queue_free()
