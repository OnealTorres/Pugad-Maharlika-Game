extends Node2D

var obstacle_detected = "0"
func _on_AreaUP_body_entered(body):
	obstacle_detected = "up"

func _on_AreaDOWN_body_entered(body):
	obstacle_detected = "down"

func _on_AreaLEFT_body_entered(body):
	obstacle_detected = "left"

func _on_AreaRIGHT_body_entered(body):
	obstacle_detected = "right"

func _on_AreaUP_body_exited(body):
	obstacle_detected = "0"

func _on_AreaDOWN_body_exited(body):
	obstacle_detected = "0"

func _on_AreaLEFT_body_exited(body):
	obstacle_detected = "0"

func _on_AreaRIGHT_body_exited(body):
	obstacle_detected = "0"
	
func get_obstacle_detected ():
	return obstacle_detected
