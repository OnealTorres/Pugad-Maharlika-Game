extends TileMap

func _ready():
	modulate.a = 1


func _on_Area2D_body_entered(body):
	modulate.a = 0

func _on_Area2D_body_exited(body):
	modulate.a = 1
