extends Node

var is_inside = false
var portals = {
	"Laoag" : "LaoagHut",
	"Santo Domingo" : "SantoDomingoParish",
	"Cabugao" : "CabugaoChurch",
	"Vigan" : "ViganSaintPaulCathedral",
	"Bantay" : "BantaySaintAugustineParish",
	"Santa" : "SantaMunicipalHall", #
	"Pidigan": "PidiganChurch",
	"San Esteban" : "SanEstebanMunicipalHall", 
	"Santa Lucia" : "SantaLuciaParish",
	"Tinguian Mountains" : "TinguianHut",
	"San Esteban Parish" : "SaintStephenParishChurch",
	"Silang House": "SilangHouse",
	"Small House":"SmallHouse",
	"Big House":"BigHouse",
	"Bell Tower": "BellTower",
	"Boss Stage": "BossStage",
}
var recent_entrance = Vector2(0,0)
var recent_loc = "Santo Domingo"

func _get_places():
	return portals.keys()
	
func _get_recent_loc_value():
	return portals.get(recent_loc)

func _get_recent_loc_key():
	return recent_loc
	
func _get_recent_entrance():
	return recent_entrance
	
func set_recent_entrance():
	pass

func _reset_recent_entrance(loc):
	recent_loc = loc
	recent_entrance = Vector2(0,0)

func _set_recent_location(loc, entrance_pos, next = true):
	if next and loc == "Boss Stage":
		get_tree().change_scene("res://scenes/boss/BossStage.tscn")
		return
	recent_loc = loc
	recent_entrance = entrance_pos
	if next and loc != "Boss Stage":
		get_tree().change_scene("res://scenes/world interior/"+portals.get(recent_loc)+".tscn")
		
func set_is_inside(value):
	is_inside = value
	
func get_is_inside():
	return is_inside

func reset_location():
	recent_loc = "Santo Domingo"
	recent_entrance = Vector2(0,0)
