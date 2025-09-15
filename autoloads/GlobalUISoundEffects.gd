extends AudioStreamPlayer

var sfx_list = {
	"click" : "res://assets/music/ui/Wood Block1.wav",
	"click2" : "res://assets/music/ui/African1.wav",
	"coins" : "res://assets/sfx/coins-2.mp3",
	"defeat":"res://assets/sfx/DEFEAT.mp3",
	"victory":"res://assets/sfx/VICTORY.mp3"
}

func _ready():
	volume_db = GlobalSoundEffects.volume_db

func sfx_play(value):
	stream = load(sfx_list[value])
	playing = true
	
func sfx_up():
	if volume_db < 0:
		volume_db += 5
		update_effect_state()
		
func sfx_down():
	if volume_db > -50:
		volume_db -= 5
		update_effect_state()
# Function to handle volume change and playing state
func update_effect_state():
	if volume_db <= -50:
		playing = false
	else:
		if not playing:
			playing = true

func _on_GlobalUISoundEffects_finished():
	playing = false
