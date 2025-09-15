extends Control

var state = false  # Initial state is false
var image_is_set = false

# Called when the node enters the scene tree for the first time.
func _ready():
	$Settings/TextureButton.queue_free()
	$"Settings/Popup/Continue".visible = false
	$"Settings/Popup/Main Menu".visible = false
	$"Settings/Popup/NinePatchRect/Logout".visible = true
	var account = DataStorage.get_account()
	$"NinePatchRect/VBoxContainer/HBoxContainer/btnprofile/name&currency banner/NinePatchRect/lblname".text = account.username

	API.handle_get_request(true, "/game/profile")
	
	if GlobalMusic.get_current_music() != "Main":
		GlobalMusic.set_music_main()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if API.profile_image and not image_is_set:
		image_is_set = true
		var texture = ImageTexture.new()  # Create a new ImageTexture
		texture.create_from_image(API.profile_image,4)  # Set the image as the texture
		$NinePatchRect/VBoxContainer/HBoxContainer/btnprofile/frame/image.texture = texture
	
	if(API.has_payload()):  # checks if there is a payload after a request
		var profile = (API.get_payload())
		if profile.has("account"):
			if not profile.account.has("acc_gold"):
				return
				
			if profile.errors != []:
				print(profile.errors[0].msg)
			else:
				DataStorage.set_profile(profile)
				
				if has_node("Loading"):
					$Loading.queue_free()
				
				$"NinePatchRect/VBoxContainer/HBoxContainer/btnprofile/name&currency banner/NinePatchRect/btnginto/lblginto".text =str(int(profile.account.acc_gold))
				$"NinePatchRect/VBoxContainer/HBoxContainer/btnprofile/name&currency banner/NinePatchRect/btnperlas/lblperlas".text = str(int(profile.account.acc_balance))
				
				if not Tracker.get_is_offer_shown():
					Tracker.set_is_offer_shown(true)
					var offers = DataStorage.get_offers_list()
					var offer_page = load("res://interface/Offer.tscn")
				
					for offer in offers:
						var offer_instance = offer_page.instance()
						offer_instance.show_offer(offer)
						add_child(offer_instance)

func _on_btnprofile_pressed():
	GlobalSoundEffects.sfx_play('click')
	if DataStorage.get_profile():
		get_tree().change_scene("res://interface/Player_Profile.tscn")

func _on_btnstory_pressed():
	GlobalSoundEffects.sfx_play('click')
	# Only allow button press if state is false (settings is not visible)
	if not state:
		get_tree().change_scene("res://interface/History.tscn")

func _on_btnarcade_pressed():
	GlobalSoundEffects.sfx_play('click')
	# Only allow button press if state is false (settings is not visible)
	if not state:
		get_tree().change_scene("res://interface/Arcade.tscn")

func _on_btnfeedback_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/UserFeedback.tscn")

func _on_btnsettings_pressed():
	GlobalSoundEffects.sfx_play('click')
	state = !state  # Toggle the state when settings button is pressed
	$Settings.show_settings()

func _on_Main_Menu_pressed():
	GlobalSoundEffects.sfx_play('click')
	state = !state
	$Popup.visible = state
	get_tree().change_scene("res://interface/Menu.tscn")

func _on_btnnotification_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Notification.tscn")

