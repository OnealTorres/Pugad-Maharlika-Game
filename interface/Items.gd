extends Control

var default_skins = {
	"Diego Silang" :"res://assets/image/character/models/default_diego.png" ,
	"Gabriela Silang":"res://assets/image/character/models/default_gabriela.png",
	"Tinguan Warrior": "res://assets/image/character/models/default_archer.png",
	"Becbec Follower":"res://assets/image/character/models/default_follower.png",
	"Filipino Elites":"res://assets/image/character/models/default_elite.png",
	"Manuel Urrutia":"res://assets/image/character/models/default_manuel.png",
	"Miguel Vicos":"res://assets/image/character/models/default_miguel.png",
	"Pedro Becbec":"res://assets/image/character/models/default_pedro.png",
	"Spaniards":"res://assets/image/character/models/default_spaniard.png"}

var premium_skins = {
	"Diego Silang" : "res://assets/image/character/models/diego_pinoy.png",
	"Gabriela Silang" : "res://assets/image/character/models/gabriela_pinoy.png"
}

func _ready():
	$NinePatchRect/VBoxContainer/HBoxGabriela/Premium.connect("buy_pressed", self,"_update_balance")
	$NinePatchRect/VBoxContainer/HBoxContainer/TextureRect/lblperlas.text = str(int(DataStorage.account.balance))
	
func _process(delta):
	if $NinePatchRect/VBoxContainer/HBoxContainer/TextureRect/lblperlas.text != str(DataStorage.account.balance):
		$NinePatchRect/VBoxContainer/HBoxContainer/TextureRect/lblperlas.text = str(int(DataStorage.account.balance))

func _update_balance(balance):
	$NinePatchRect/VBoxContainer/HBoxContainer/TextureRect/lblperlas.text = str(int(balance))

func set_character(char_name):
	
	var is_available = false
	var items = DataStorage.skins_available
	var item_char = null
	var progress = Tracker.get_progress()
	
	print(items)
	for item in items:
		
		if item.item_holder == char_name and item.item_enabled:
			item_char = item
			is_available = true
	
	$NinePatchRect/VBoxContainer/HBoxGabriela/Default.set_skin(load(default_skins[char_name]), "Default", null,null, true)

	if premium_skins.has(char_name) and is_available:
		$NinePatchRect/VBoxContainer/HBoxGabriela/Premium.visible = true
		$NinePatchRect/VBoxContainer/HBoxGabriela/Premium.set_skin(load(premium_skins[char_name]),"Maharlika",str(int(item_char.item_value)),item_char.item_name,item_char.item_name in progress.skins)
	else:
		$NinePatchRect/VBoxContainer/HBoxGabriela/Premium.visible = false
		
func _on_btnback_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_parent().play_backwards()
