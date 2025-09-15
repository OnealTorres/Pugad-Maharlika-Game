extends Area2D
signal on_entered_stair(endpoint)
export var endpoint = 0

func _on_Stairs_body_entered(body):

	if endpoint == 0:
		print("Please enter a endpoint")
		
	emit_signal("on_entered_stair", endpoint)
	
