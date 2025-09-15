extends Node2D

export (String, "Laoag","Santo Domingo" ,"Cabugao" ,"Vigan" ,"Bantay" ,"Santa" ,"Pidigan","San Esteban" , "Santa Lucia" ,"Tinguian Mountains") var town_name = null

func _ready():
	$Label.text = town_name
	name = town_name

