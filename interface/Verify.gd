extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.



func _on_btncreateaccount_pressed():

	OS.shell_open(API.get_serverUrl() + "/auth/activate?id=" + str(DataStorage.get_player_id()))
	get_tree().change_scene("res://interface/Login.tscn")
