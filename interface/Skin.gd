extends Control

var skin_price = "0"
var skin_name = ""
var perlas = DataStorage.account.balance
var is_premium_on = false
var enemies = [
	"Diego Silang",
	"Gabriela Silang",
	"Tinguan Warrior",
	"Becbec Follower",
	"Filipino Elites",
	"Manuel Urrutia",
	"Miguel Vicos",
	"Pedro Becbec",
	"Spaniards"
]


signal buy_pressed(balance)

func _ready():
	randomize()

func set_skin(skin_model, skinname, price, item_name, is_bought):
	is_premium_on = false
	skin_price = "0"
	
	$SkinContainer1/Skinframecontainer/imgskin.texture = skin_model
	$SkinContainer1/lblname.text = skinname
	var progress = Tracker.get_progress()
	skin_name = item_name
	print(skinname,progress.skins)
	if is_bought and not price:
		$HBoxContainer/btnbuy.visible = false
		$HBoxContainer/btnequip.visible = true
	
	elif is_bought and item_name in progress.skins:
		$HBoxContainer/btnbuy.visible = false
		$HBoxContainer/btnequip.visible = true
		is_premium_on = true
	else:
		$HBoxContainer/btnequip.visible = false
		$HBoxContainer/btnbuy.visible = true
	
	if price:
		skin_price = price
		$HBoxContainer/btnbuy/Label2.text = price
		$HBoxContainer/btnbuy/TextureRect2.texture = load("res://assets/image/Perlas.png")
		
func _on_btnbuy_pressed():
	GlobalSoundEffects.sfx_play('click')
	perlas = DataStorage.account.balance
	if int(perlas) >= int(skin_price):
		var progress = Tracker.get_progress()
		progress.skins.append(skin_name)
		Tracker.set_progress(progress)
		DataStorage.account.balance = int(DataStorage.account.balance) - int(skin_price)
		emit_signal("buy_pressed",DataStorage.account.balance)
		$HBoxContainer/btnequip.visible = true
		$HBoxContainer/btnbuy.visible = false
		
		update_perlas()
		update_progress()


func _on_btnequip_pressed():
	GlobalSoundEffects.sfx_play('click')
	if is_premium_on and skin_price != "0":
		GlobalFighterSelection.set_is_skin_on(true)
	
	var index =  randi() % enemies.size()
	var enemy = enemies[index - 1]
	GlobalFighterSelection.set_selected_enemy_name(enemy)
	GlobalFighterSelection.set_selected_characters()

	get_tree().change_scene("res://interface/StageSelection.tscn")
		
func update_progress():
	API.handle_put_request(false, "/game/progress/update", {"progressData": Tracker.get_progress(), "skin" : skin_name} )

		
func update_perlas():
	API.handle_put_request(false, "/game/perlas/update", {"amount":  int(DataStorage.account.balance)})
		


