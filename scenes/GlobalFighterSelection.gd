extends Node

var selected_characters = []
#var selected_characters = ["res://character/Gabriela Silang/Gabriela Silang.tscn","res://character/Diego Silang/Diego Silang.tscn"]
var selected_player = null
var selected_player2 = null

var player_health = 100
var is_jumping = null
var isAttacking = null
var isonSkill = null
var isonUlt = null
var ultimate_is_available = null
var special_is_on_cooldown = null
var hitsuccess = null
var is_skin_on = false
var special_cooldown_timer = null
var is_injured = null

var list_characters = {"Gabriela Silang":
"res://character/Gabriela Silang/Gabriela Silang.tscn",
"Diego Silang":
"res://character/Diego Silang/Diego Silang.tscn",
"Pedro Becbec":
"res://character/Pedro Becbec/Pedro Becbec.tscn",
"Filipino Elites":
"res://character/Filipino Elites/Filipino Elites.tscn",
"Miguel Vicos":
"res://character/Miguel Vicos/Miguel Vicos.tscn",
"Becbec Follower":
"res://character/Becbec Follower/Becbec Follower.tscn",
"Spaniards":
"res://character/Spaniards/Spaniards.tscn",
"Tinguan Warrior":
"res://character/Tinguan Warrior/Tinguan Warrior.tscn",
"Manuel Urrutia":
"res://character/Manuel Urrutia/Manuel Urrutia.tscn",
"BotDiego Silang":
"res://character/Enemy/BotDiego Silang.tscn"
}

var selected_player_name = ""

var selected_enemy_name = ""

#for testing purposes
#var selected_player_name = ""
#
#var selected_enemy_name = ""

#func _ready():
#	set_selected_characters()

func set_selected_player_name(name):
	selected_player_name = name

func get_selected_player_name():
	return selected_player_name 

func set_selected_characters():
	
	selected_player = list_characters[selected_player_name]
	selected_player2 =list_characters[selected_enemy_name]
	
	selected_characters = [list_characters[selected_player_name],list_characters[selected_enemy_name]]
	
	
	
func get_selected_characters():
	return selected_characters

func set_selected_enemy_name(name):
	selected_enemy_name = name

func get_selected_enemy_name():
	return selected_enemy_name
	
func get_is_skin_on():
	return is_skin_on

func set_is_skin_on(value):
	is_skin_on = value
