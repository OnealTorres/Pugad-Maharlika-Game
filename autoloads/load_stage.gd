extends Node

# For Notification Module
var is_notifiation_button_pressed = false

# Dictionary of stages with their respective layers
var stages = {
	"stage1": {
#		"background" : "res://assets/image/Background Image/Stage BG/Houses/Gabriela house/GabrielasHouse bg .png",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Houses/Gabriela house/GabrielasHouse Fg .png",
		"ground" : "res://assets/image/Background Image/Stage BG/Houses/Gabriela house/Gabrielas House .png"
	},
	"stage2": {
#		"background": "res://tilemap/Stage2_forest.tres", 
#		"foreground": "res://assets/image/Background Image/Stage BG/forest/Forest_with_falls fg.png",
		"ground": "res://tilemap/Stage2bg.tres"
	},
	"stage3":{
#		"background" : "res://tilemap/vigan_background.tres",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Houses/Vigan City/Vigan fg .png",
		"ground" : "res://tilemap/vigan.tres"
	},
	"stage4":{
#		"background" : "res://tilemap/silang_camp_background.tres",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Houses/Silang\'s Camp/Silang\'s Camp foreground.png",
		"ground" : "res://tilemap/silang_camp.tres"
	},
	"stage5":{
#		"background" :"res://tilemap/bantay_church_background.tres" ,
#		"foreground" : "res://tilemap/bantay_church_foreground.tres",
		"ground" : "res://tilemap/bantay_church.tres"
	},
	"stage6":{
#		"background" : "res://tilemap/bantay_town_background.tres",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Houses/Suburbs of bantay/Bantay background.png",
		"ground" : "res://tilemap/bantay_town.tres"
	},
	"stage7":{
#		"background" : "res://tilemap/loag_beach_background.tres",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Sea/fg/Sea foreground.png",
		"ground" : "res://tilemap/loag_beach.tres"
	},
	"stage8":{
#		"background" : "res://tilemap/abra_river_background.tres",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Abra River/Abra River foreground.png",
		"ground" : "res://tilemap/abra_river.tres"
	},
	"stage9":{
#		"background" : "res://tilemap/mountains_background.tres",
#		"foreground" : "res://tilemap/mountains_foreground.tres",
		"ground" : "res://tilemap/mountains.tres"
	},
	"stage10":{
#		"background" : "res://tilemap/rice_fields_background.tres",
#		"foreground" : "res://assets/image/Background Image/Stage BG/Palayan/Palayan foreground.png",
		"ground" : "res://tilemap/rice_fields.tres"
	},
	"stage11":{
#		"background" :"res://assets/image/Background Image/Stage BG/Houses/Town of Santa/Santa bg.png" ,
#		"foreground" : "res://assets/image/Background Image/Stage BG/Houses/Town of Santa/Santa foreground.png",
		"ground" : "res://assets/image/Background Image/Stage BG/Houses/Town of Santa/Santa .png"
	},
}

# Variable to store the current selected stage
var current_stage = ""

# Function to set the current stage
func set_current_stage(stage_name: String) -> void:
	if stages.has(stage_name):
		current_stage = stage_name
	else:
		print("Stage not Found: ", stage_name)

# Function to get the current stage
func get_current_stage() -> String:
	return current_stage

# Function to get the layers of the current stage
func get_stage_layers(stage_name: String) -> Dictionary:
	if stages.has(stage_name):
		return stages[stage_name]
	else:
		print("Stage not Found: ", stage_name)
		return {}
