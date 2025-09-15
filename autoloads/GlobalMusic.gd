extends AudioStreamPlayer

var music_list = {
	"Main": "res://assets/music/collection/Flying.wav", 
	"Roam": "res://assets/music/collection/IslandScenery.wav",
	"Inside": "res://assets/music/collection/InLoneliness.wav", 
	"Boss": "res://assets/music/collection/LudumDare.ogg",
	"Quest": "res://assets/music/collection/ToArms.wav", 
	"Fight": "res://assets/music/collection/1. Echoes of Valhalla.mp3"
}

var file_path = "user://json/Settings.txt"
var settings_content = read_text_file(file_path)
var current_music = "Main"

# Helper function to read the settings file
func read_text_file(file_path):
	var device_id = OS.get_unique_id()  # Generates a unique ID for the device
	var settings_template = {"music": 0, "sfx": 0, "tutorial": false, "deviceId": device_id}
	
	var file = File.new()
	var dir = Directory.new()

	# Create the directory if it doesn't exist
	if not dir.dir_exists("user://json"):
		dir.make_dir("user://json")

	# Check if the file exists; if not, create it with the template
	if not file.file_exists(file_path):
		print("File does not exist, creating file with template:", file_path)
		write_text_file(settings_template)
	else:
		if file.open(file_path, File.READ) == OK:
			var file_content = JSON.parse(file.get_as_text())
			file.close()
			if file_content.error == OK:
				var result = file_content.result
				volume_db = result.music
				return result

	return settings_template

# Helper function to write data to the settings file
func write_text_file(data):
	var text = JSON.print(data)
	print("Writing data to file:", text)
	var file = File.new()
	if file.open(file_path, File.WRITE) == OK:
		file.store_string(text)
		file.close()
	else:
		print("Failed to open file for writing:", file_path)

# Function to get the current music name
func get_current_music():
	return current_music

# Callback when music finishes playing
func _on_GlobalMusic_finished():
	playing = true

# Functions to set different music tracks
func set_music_main():
	stream = load(music_list["Main"])
	current_music = "Main"

func set_music_roam():
	stream = load(music_list["Roam"])
	current_music = "Roam"

func set_music_quest():
	stream = load(music_list["Quest"])
	current_music = "Quest"

func set_music_inside():
	stream = load(music_list["Inside"])
	current_music = "Inside"

func set_music_boss():
	stream = load(music_list["Boss"])
	current_music = "Boss"

func set_music_fight():
	stream = load(music_list["Fight"])
	current_music = "Fight"

# Function to handle volume change and playing state
func update_music_state():
	if volume_db <= -50:
		playing = false
		print("Music muted")
	else:
		if not playing:
			playing = true
			print("Music resumed")

# Increase volume and update state
func music_up():
	if volume_db < 0:
		volume_db += 5
		settings_content.music = volume_db
		write_text_file(settings_content)
		update_music_state()

# Decrease volume and update state
func music_down():
	if volume_db > -50:
		volume_db -= 5
		settings_content.music = volume_db
		write_text_file(settings_content)
		update_music_state()
