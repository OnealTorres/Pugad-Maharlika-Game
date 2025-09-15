extends Control

var texture_rects = []
#Variable to Handle the Texture_rect
var active_texture_rect = null
var characters = [{"1": "Diego Silang"}, 
	{"2" :"Gabriela Silang"}, 
	{"3": "Tinguan Warrior"}, 
	{"4" :"Becbec Follower"},
	{"5": "Filipino Elites"},
	{"6": "Manuel Urrutia"}, 
	{"7": "Miguel Vicos"},
	{"8": "Pedro Becbec"}, 
	{"9": "Spaniards"}]
	
var unlocked_characters = []
var unlocked_list_keys = []
var is_loaded = false
var gold = 0
var balance = 0
var price = 8000
var progress = Tracker.get_progress()
var selected_character_index = 0
		
func _ready():
	Engine.time_scale = 1
	if GlobalMusic.get_current_music() != "Main":
		GlobalMusic.set_music_main()
	
	Tracker.set_is_history(false)
	add_child(load("res://interface/Loading.tscn").instance())
	$NinePatchRect2.rect_size = Vector2(1600,720)
	$Items.rect_size = Vector2(1600,720)
	
	#Populate the texture_rects array
	texture_rects.append($NinePatchRect2/NinePatchRect/btndiego/img_selected_diego)
	texture_rects.append($NinePatchRect2/NinePatchRect/btngabriela/img_selected_gabriela)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnarchers/img_selected_archers)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnfollowers/img_selected_followers)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnelite/img_selected_elite)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnarza/img_selected_arza)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnvicos/img_selected_vicos)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnbecbec/img_selected_becbec)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnspaniards/img_selected_spaniards)
	texture_rects.append($NinePatchRect2/NinePatchRect/btnlockedchar/img_selected_locked)
	# For animation
	
	
	#Connect each buttons's pressed signal to the respective function
	$NinePatchRect2/NinePatchRect/btnarchers.connect("pressed", self, "_on_btnarchers_pressed")
	$NinePatchRect2/NinePatchRect/btnfollowers.connect("pressed", self, "_on_btnfollowers_pressed")
	$NinePatchRect2/NinePatchRect/btndiego.connect("pressed", self, "_on_btndiego_pressed")
	$NinePatchRect2/NinePatchRect/btngabriela.connect("pressed", self, "_on_btngabriela_pressed")
	$NinePatchRect2/NinePatchRect/btnelite.connect("pressed", self, "_on_btnelite_pressed")
	$NinePatchRect2/NinePatchRect/btnarza.connect("pressed", self, "_on_btnarza_pressed")
	$NinePatchRect2/NinePatchRect/btnvicos.connect("pressed", self, "_on_btnvicos_pressed")
	$NinePatchRect2/NinePatchRect/btnbecbec.connect("pressed", self, "_on_btnbecbec_pressed")
	$NinePatchRect2/NinePatchRect/btnspaniards.connect("pressed", self, "_on_btnspaniards_pressed")
	$NinePatchRect2/NinePatchRect/btnrandom_mode.connect("pressed", self, "_on_btnrandom_mode_pressed")
	$NinePatchRect2/NinePatchRect/btnlockedchar.connect("pressed", self, "_on_btnlockedchar_pressed")
	
	if GlobalMusic.get_current_music() != "Main":
		GlobalMusic.set_music_main()
	
	get_arcade()
	GlobalSoundEffects.sfx_play("chooseyourcharacter")

func unlock_characters():
	for character in unlocked_characters:
		if character.has("1"):
			unlocked_list_keys.append(1)
			
		elif character.has("2"):
			$NinePatchRect2/NinePatchRect/btngabriela/imglocked_gabriela.visible = false
			unlocked_list_keys.append(2)
		
		elif character.has("3"):
			$NinePatchRect2/NinePatchRect/btnarchers/imglocked_archer.visible = false
			unlocked_list_keys.append(3)
		
		elif character.has("4"):
			$NinePatchRect2/NinePatchRect/btnfollowers/imglocked_follwers.visible = false
			unlocked_list_keys.append(4)
						
		elif character.has("5"):
			$NinePatchRect2/NinePatchRect/btnelite/imglocked_elite.visible = false
			unlocked_list_keys.append(5)
		
		elif character.has("6"):
			$NinePatchRect2/NinePatchRect/btnarza/imglocked_arza.visible = false
			unlocked_list_keys.append(6)
			
		elif character.has("7"):
			$NinePatchRect2/NinePatchRect/btnvicos/imglocked_vicos.visible = false
			unlocked_list_keys.append(7)
			
		elif character.has("8"):
			$NinePatchRect2/NinePatchRect/btnbecbec/imglocked_becbec.visible = false
			unlocked_list_keys.append(8)
		
		elif character.has("9"):
			$NinePatchRect2/NinePatchRect/btnspaniards/imglocked_spaniards.visible = false
			unlocked_list_keys.append(9)
			
func _on_btnback_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Menu.tscn")

func _on_btnselect_pressed():
	GlobalSoundEffects.sfx_play('click')
	var character = characters[selected_character_index]
	for key in characters[selected_character_index]:
		$Items.set_character(character[key])
		GlobalFighterSelection.set_selected_player_name(character[key])
		print(character[key])
		
	$AnimationPlayer.play("character_slide_out")
	
func _on_btnfollowers_pressed():
	selected_character_index = 3
	if unlocked_list_keys.has(4):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
		
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "becbecfollower_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true	
	$NinePatchRect2/charbannerdown/lblplayer.text = "Follower"
	show_texture_rect($NinePatchRect2/NinePatchRect/btnfollowers/img_selected_followers)

func _on_btnarchers_pressed():
	selected_character_index = 2
	if unlocked_list_keys.has(3):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
	
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "archer_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true	
	$NinePatchRect2/charbannerdown/lblplayer.text = "Tingguian Archer"
	
	show_texture_rect($NinePatchRect2/NinePatchRect/btnarchers/img_selected_archers)

func _on_btndiego_pressed():
	selected_character_index = 0
	if unlocked_list_keys.has(1):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
		
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "diego_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Diego Silang"
	
	show_texture_rect($NinePatchRect2/NinePatchRect/btndiego/img_selected_diego)
	

func _on_btngabriela_pressed():
	selected_character_index = 1
	if unlocked_list_keys.has(2):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
		
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "gabriela_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Gabriela Silang"
	
	show_texture_rect($NinePatchRect2/NinePatchRect/btngabriela/img_selected_gabriela)


func _on_btnelite_pressed():
	selected_character_index = 4
	if unlocked_list_keys.has(5):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
	
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "elite_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Filipino Elite"

	show_texture_rect($NinePatchRect2/NinePatchRect/btnelite/img_selected_elite)


func _on_btnarza_pressed():
	selected_character_index = 5
	if unlocked_list_keys.has(6):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
	
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "manuelurrutia_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Manuel Arza"

	show_texture_rect($NinePatchRect2/NinePatchRect/btnarza/img_selected_arza)


func _on_btnvicos_pressed():
	selected_character_index = 6
	if unlocked_list_keys.has(7):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
	
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "miguelvicos_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Miguel Vicos"

	show_texture_rect($NinePatchRect2/NinePatchRect/btnvicos/img_selected_vicos)


func _on_btnbecbec_pressed():
	selected_character_index = 7
	if unlocked_list_keys.has(8):
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
	
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "pedrobecbec_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Pedro Becbec"

	show_texture_rect($NinePatchRect2/NinePatchRect/btnbecbec/img_selected_becbec)


func _on_btnspaniards_pressed():
	selected_character_index = 8
	if unlocked_list_keys.has(9):
		
		$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	else:
		$NinePatchRect2/HBoxContainer2/btnselect.visible = false
		$NinePatchRect2/HBoxContainer2/btnbuy.visible = true
		
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "spaniards_idle"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Spaniard"

	show_texture_rect($NinePatchRect2/NinePatchRect/btnspaniards/img_selected_spaniards)

# Random Character Selection
func _on_btnrandom_mode_pressed():
	randomize()
	$NinePatchRect2/HBoxContainer2/btnselect.visible = false
	$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = false
#	$NinePatchRect2/HBoxContainer/AnimatedSprite.animation = "diego_idle"
#	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = true
#	show_texture_rect($NinePatchRect2/NinePatchRect/btnrandom_mode/img_selected_random)
	if unlocked_list_keys.size() > 0:
		# Randomly select one of the characters
		var random_char = 	randi() % unlocked_list_keys.size()
		selected_character_index = unlocked_list_keys[random_char] - 1
		
		#Based on the selected character, call the function
		match selected_character_index:
			0:
				_on_btndiego_pressed()
			1: 
				_on_btngabriela_pressed()
			2:
				_on_btnarchers_pressed()
			3:
				_on_btnfollowers_pressed()
			4:
				_on_btnelite_pressed()
			5:
				_on_btnarza_pressed()
			6:
				_on_btnvicos_pressed()
			7:
				_on_btnbecbec_pressed()
			8:
				_on_btnspaniards_pressed()
		show_texture_rect($NinePatchRect2/NinePatchRect/btnrandom_mode/img_selected_random)
	
func _on_btnlockedchar_pressed():
	$NinePatchRect2/HBoxContainer2/btnselect.visible = false
	$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
	$NinePatchRect2/HBoxContainer/img_character_frame.visible = true
	$NinePatchRect2/charbannerdown/lblplayer.text = "Coming Soon!"
	$NinePatchRect2/HBoxContainer/AnimatedSprite.visible = false
	
	show_texture_rect($NinePatchRect2/NinePatchRect/btnlockedchar/img_selected_locked)
	
func show_texture_rect(selected_texture_rect):
	GlobalSoundEffects.sfx_play('click')
	if active_texture_rect != null:
		active_texture_rect.visible = false
		
	if selected_texture_rect:
		selected_texture_rect.visible = true
		active_texture_rect = selected_texture_rect


func _on_btnbuy_pressed():
	GlobalSoundEffects.sfx_play('click')
	if int(gold) >= price:

		if int(gold) >= price:
			$NinePatchRect2/HBoxContainer2/btnbuy.visible = false
			$NinePatchRect2/HBoxContainer2/btnselect.visible = true
		else:
			$NinePatchRect2/HBoxContainer2/btnbuy.disabled = true
			
		gold = int(gold) - price 
	
		DataStorage.account.gold = str(gold)
		progress.characters.append(characters[selected_character_index])
		unlocked_characters = progress.characters
		unlock_characters()
		
		Tracker.set_progress(progress)
		
		
		update_gold()
		update_progress()
		
		$NinePatchRect2/lblgold.text = str(int(gold))
		
		if int(gold) < price:
			$NinePatchRect2/HBoxContainer2/btnbuy.disabled = true

func play_backwards():
	$AnimationPlayer.play_backwards("character_slide_out")
	
func get_arcade():
	API.handle_get_request(true, "/game/arcade")
	
func _process(delta):
	if(API.has_payload()):#checks if there is a payload after a request
		var result = API.get_payload()
		# Destructure the code 
		if result.errors != []:
			if has_node("Loading"):
				get_node("Loading").queue_free()
			is_loaded = false
		elif result.has("items"):
			if has_node("Loading"):
				get_node("Loading").queue_free()
				
			is_loaded = true
			DataStorage.account = result.account
			DataStorage.skins_available = result.items 

			gold = int(DataStorage.account.gold)
			$NinePatchRect2/lblgold.text = str(int(DataStorage.account.gold))
			
			print(DataStorage.skins_available)
			
			gold = DataStorage.account.gold
			balance = DataStorage.account.balance
			unlocked_characters = progress.characters

			$NinePatchRect2/HBoxContainer2/btnbuy/Label2.text = str(int(price))
			$NinePatchRect2/lblgold.text = str(int(gold))
			
			unlock_characters()

			if int(gold) >= price:
				$NinePatchRect2/HBoxContainer2/btnbuy.disabled = false
			else:
				$NinePatchRect2/HBoxContainer2/btnbuy.disabled = true
	
			
			
func update_gold():
	API.handle_put_request(false, "/game/gold/update",{"amount": DataStorage.account.gold})
	
func update_progress():
	API.handle_put_request(false, "/game/progress/update", {"progressData": Tracker.get_progress()})

