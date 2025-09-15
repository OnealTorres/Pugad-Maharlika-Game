extends Control
signal is_confirmed(response)
export var autohide = true

func _ready():
	#initialized the visibility
	visible = false

func _on_btnyes_pressed():
	GlobalSoundEffects.sfx_play('click')
	#emits a signal when button is pressed
	emit_signal("is_confirmed", true)
	if autohide:
		visible = false


func _on_btnno_pressed():
	GlobalSoundEffects.sfx_play('click')
	#emits a signal when button is pressed
	emit_signal("is_confirmed", false)
	if autohide:
		visible = false
	
func show():
	visible = true


func _on_TextureButton_pressed():
	GlobalSoundEffects.sfx_play('click')
	$".".visible = false
