extends Control


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var image_is_set = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func _ready():
	var profile = DataStorage.get_profile()
	_display_profile(profile) #displaying profile

func _display_profile(profile):
	
	var account_profile = profile.account
	var progress = account_profile.acc_progress
	var account_info = $NinePatchRect/VBoxContainer/TextureRect/HBoxContainer/HBoxContainer2/VBoxContainer
	# Get the number of wins and losses
	var wins = account_profile.acc_win
	var losses = account_profile.acc_lose

	# Calculate total games played
	var total_games = wins + losses

	# Calculate win rate percentage (avoid division by zero)
	var win_rate = 0
	if total_games > 0:
		win_rate = (wins / total_games) * 100
	
	
	#Display the account profiles
	$NinePatchRect/VBoxContainer/TextureRect/HBoxContainer/HBoxContainer2/VBoxContainer/player_name.text = account_profile.acc_username
	$NinePatchRect/VBoxContainer/TextureRect/HBoxContainer/HBoxContainer2/VBoxContainer/player_email.text = account_profile.acc_email
	$NinePatchRect/VBoxContainer/TextureRect/HBoxContainer/HBoxContainer2/VBoxContainer/perlas/perlas_amount.text = account_profile.acc_balance
	#Display the progress
#	$NinePatchRect/VBoxContainer2/TextureRect2/VBoxContainer/HBoxContainer/number_comp_story.text = progress.prg_quest
	$TextureRect2/no_ginto.text = str(account_profile.acc_win)
	$TextureRect/VBoxContainer/HBoxContainer5/no_losses_lbl.text = str(account_profile.acc_lose)
	$TextureRect/VBoxContainer/HBoxContainer5/no_wins_lbl.text = str(account_profile.acc_win)
	$TextureRect/VBoxContainer/HBoxContainer5/no_win_rate_lbl.text = str(round(win_rate)) + "%"
	
	var completed_stories = 0

	# Iterate through each story in progress["stories"]
	for story_key in progress["stories"]:
		var story_data = progress["stories"][story_key]
		
		# Check if the story has 6 or more completed quests
		if int(story_data["completed"]) >= 6:
			completed_stories += 1
	
	#Display Contents
	$TextureRect2/no_skins.text = str(progress.skins.size())
	$TextureRect2/number_comp_story.text = str(completed_stories)
	$TextureRect2/no_ginto.text = str(DataStorage.account.gold)
	$TextureRect2/list_characters.text = str(progress.characters.size())
	
func _process(delta):
	if API.profile_image and not image_is_set:
		image_is_set = true
		var texture = ImageTexture.new()  # Create a new ImageTexture
		texture.create_from_image(API.profile_image,4)  # Set the image as the texture
		$NinePatchRect/VBoxContainer/TextureRect/HBoxContainer/TextureRect/profileframe/picture.texture= texture
			

func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")

