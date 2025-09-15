extends YSort

var npc_list = {}
var quest_interactive = ["Spanish Priest", "Fishermen", "Town Person", "Bystander", "GabrielaSilang", "Don Diego Aldais", "Sebastian Andaya", "Tingguan Warrior", "Filipino Archer", "Silang Force"]
var quest_enemies = ["Filipino Elites", "Spaniards", "Miguel Vicos y Mendoza", "PedroBecbec", "BecbecFollower ", "Manuel de Arza y Urrutia"]
export (String, "stage1", "stage2", "stage3", "stage4", "stage5", "stage6", "stage7", "stage8", "stage9", "stage10", "stage11") var stage = "stage1"
# Called when the node enters the scene tree for the first time.

#func _ready():
#	if not Tracker.get_current_enemies():
#		var quest = load("res://scenes/quest/Story1/Quest 1.tscn").instance()
#		var children = quest.get_children()
#
#		var index = 0
#		var enemies = {}
#		for child in children:
#			if index != 0:
#				enemies[child.name] = false
#			index += 1
#		print(enemies)
#		Tracker.set_current_enemies(enemies)
#	else:
#		print(Tracker.get_current_enemies())
#		print(Tracker.get_check_current_enemy())
#		if Tracker.get_current_enemies() and Tracker.get_current_enemies()[Tracker.get_check_current_enemy()]:
#			get_node(Tracker.get_check_current_enemy).set_is_engage(true)
