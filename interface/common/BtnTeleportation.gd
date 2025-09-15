extends Button

var position = Vector2(0,0)
signal tp_pressed(location)

func _set_position(pos):
	position = pos
	
func _on_BtnTeleportation_pressed():
	emit_signal("tp_pressed", position)
