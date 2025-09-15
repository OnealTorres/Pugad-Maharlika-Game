extends Node2D

signal npc_move(pos)
signal npc_exited()

var area_entered = Vector2(0,0)

func get_area_entered():
	return area_entered

func _on_AreaUP_body_entered(_body):
	area_entered = $AreaUP/Position2D.global_position
	emit_signal("npc_move", "up")

func _on_AreaDOWN_body_entered(_body):
	area_entered = $AreaDOWN/Position2D.global_position
	emit_signal("npc_move", "down")

func _on_AreaLEFT_body_entered(_body):
	area_entered = $AreaLEFT/Position2D.global_position
	emit_signal("npc_move", "left")

func _on_AreaRIGHT_body_entered(_body):
	area_entered = $AreaRIGHT/Position2D.global_position
	emit_signal("npc_move", "right")

func _on_AreaUP_body_exited(_body):
	emit_signal("npc_exited")
	
func _on_AreaDOWN_body_exited(_body):
	emit_signal("npc_exited")

func _on_AreaLEFT_body_exited(_body):
	emit_signal("npc_exited")

func _on_AreaRIGHT_body_exited(_body):
	emit_signal("npc_exited")
