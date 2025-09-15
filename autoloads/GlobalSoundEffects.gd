extends AudioStreamPlayer

var sfx_list = {
	"punch" : "res://assets/sfx/punch.wav" ,
	"block" : "res://assets/sfx/block.wav",
	"jump" : "res://assets/sfx/jump.wav",
	"gunshot" : "res://assets/sfx/gunshot.wav",
	"sword1" : "res://assets/sfx/sword1.mp3",
	"sword2" : "res://assets/sfx/sword2.mp3",
	"sword3" : "res://assets/sfx/sword3.mp3",
	"dagger1" : "res://assets/sfx/dagger1.mp3",
	"dagger2" : "res://assets/sfx/dagger2.mp3",
	"stun" : "res://assets/sfx/stun.wav",
	"hit" : "res://assets/sfx/hit.wav",
	"powerup" : "res://assets/sfx/powerup.wav",
	"diego_introduction": "res://assets/sfx/diego-introduction-message.mp3",
	"gabriela_introduction": "res://assets/sfx/gabriela-introduction-message.mp3",
	"chooseyourcharacter":"res://assets/sfx/CHOOSE YOUR CHARACTER.mp3",
	"fight":"res://assets/sfx/FIGHT.mp3",
	"selectthearena":"res://assets/sfx/SELECT THE ARENA.mp3",
}

var file_path = "user://json/Settings.txt"
var settings_content = read_text_file(file_path)
var temp = null

func read_text_file(file_path):
	var device_id = OS.get_unique_id()  # Generates a unique ID for the device
	var settings_template = {"music": 0, "sfx": 0, "tutorial": false, "deviceId": device_id}
	
	var file = File.new()
	
	# Check if the directory exists; if not, create it
	var dir = Directory.new()
	if not dir.dir_exists("user://json"):
		dir.make_dir("user://json")
	
	# Check if the file exists; if not, create it with the template
	if not file.file_exists(file_path):
		print("File does not exist, creating file with template: ", file_path)
		write_text_file(settings_template)  # Write the template as initial content
	else:
		if file.open(file_path, File.READ) == OK:
			var file_content = JSON.parse(file.get_as_text())
			file.close()
			
			if file_content.error == OK:
				var result = file_content.result
				volume_db = result.sfx
				return result
				
	return settings_template


func write_text_file(data):
	var text = JSON.print(data)
	print("Writing data to file:", text)  # Debug output to check what is being written
	
	var file = File.new()
	if file.open(file_path, File.WRITE) == OK:
		file.store_string(text)  # Write the JSON string into the file
		file.close()
	else:
		print("Failed to open file for writing:", file_path)

func sfx_play(value):
	if sfx_list.has(value):
		stream = load(sfx_list[value])
		playing = true
	else:
		GlobalUiSoundEffects.sfx_play(value)
		
func sfx_up():
	if volume_db < 0:
		volume_db += 5
		settings_content.sfx = volume_db
		GlobalUiSoundEffects.sfx_up()
		write_text_file(settings_content)
		update_effect_state()
	
func sfx_down():
	if volume_db > -50:
		volume_db -= 5
		settings_content.sfx = volume_db
		GlobalUiSoundEffects.sfx_down()
		write_text_file(settings_content)
		update_effect_state()

# Function to handle volume change and playing state
func update_effect_state():
	if volume_db <= -50:
		stop_all_sfx()  # Stop all playing SFX
		print("Effects muted")
	else:
		print("Effects resumed")

# New function to stop all sound effects and reset state
func stop_all_sfx():
	stop()  # Stop current AudioStreamPlayer playback
	stream = null  # Clear the audio stream to prevent resuming paused SFX
			
func _on_GlobalSoundEffects_finished():
	playing = false

func pause():
	temp = $".".get_playback_position()
	$".".stop()

func resume():
	$".".play()
	$".".seek(temp)

func is_playing_intro():
	if temp:
		return true
	else:
		return false 

func reset_playing_intro():
	temp = null
