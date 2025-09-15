extends Control
var is_visible = false
var is_changed = false
var location = Vector2(0,0)

func _ready():
	$TeleportationUI.visible = false
	
	var positions = preload("res://interface/common/Positions.tscn")
	positions = positions.instance()
	positions = positions.get_children()
	var tpbutton = preload("res://interface/common/BtnTeleportation.tscn")
	
	for loc in positions:
		var tpbutton_instance = tpbutton.instance()
		
		tpbutton_instance.text = loc.name
		tpbutton_instance._set_position(loc.position)
		tpbutton_instance.connect("tp_pressed", self, "_change_player_pos")
		
		$TeleportationUI/NinePatchRect/btncontainer.add_child(tpbutton_instance)

func _loc_changed():
	return is_changed

func _change_player_pos(pos):
	is_changed = true
	location = pos

func _get_location():
	return location

func _reset():
	is_changed = false

func _on_btnTP_pressed():
	GlobalSoundEffects.sfx_play('click')
	is_visible = !is_visible
	$TeleportationUI.visible = is_visible
	





