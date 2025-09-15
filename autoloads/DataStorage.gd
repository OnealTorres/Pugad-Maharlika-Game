extends Node

var notifications = []
var profile = {}
var player_id = null

var jwt_token = null
var refresh_token = null
var role = "P"
var account = {"gold": 20000, "balance": 400}
var skins_available = [
	{"item_name" : "Diego Silang - Maharlika","item_holder": "Diego Silang", "item_value" : 400, "item_enabled": true },
	{"item_name" : "Gabriela Silang - Maharlika","item_holder": "Gabriela Silang", "item_value" : 400, "item_enabled": true, }
]
var game_data = {}

var offers_list = ["res://assets/image/offers/5.png","res://assets/image/offers/6.png"]

func _ready():
	#randomize the seed
	randomize() 

func get_offers_list():
	return offers_list
	
func get_profile():
	return profile

func set_profile(value):
	profile = value

func get_role():
	return role

func set_role(value):
	role = value

func get_game_data():
	return game_data

func set_game_data(value):
	game_data = value

func get_notifications():
	return notifications

func set_notifications(value):
	notifications = value

func set_jwt_token(token):
	jwt_token = token
	
func get_jwt_token():
	return jwt_token

func set_refresh_token(token):
	refresh_token = token

func get_refresh_token():
	return refresh_token

func get_account():
	return account
	
func set_account(data):
	account = data
#
#func update_gold(amount):
#
func set_player_id(value):
	player_id = value

func get_player_id():
	return player_id
