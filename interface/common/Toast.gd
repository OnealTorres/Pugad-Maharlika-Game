extends Control
var elapsed = 0
var time = 0

func ready():
	visible = false
func _show(msg:String,duration:int):
	$TextureRect/lbl_msg.text = msg
	$AnimationPlayer.play("show")
	time = duration
	$Timer.start()


func _on_Timer_timeout():
	elapsed +=1
	if time >= elapsed:
		$Timer.stop()
		$AnimationPlayer.play_backwards("show")
