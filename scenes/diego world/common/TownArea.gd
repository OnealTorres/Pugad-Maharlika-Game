extends Area2D

export (String, "Laoag", "Santo Domingo" ,"Cabugao" ,"Vigan" ,"Bantay" ,"Santa" ,"Pidigan","San Esteban" , "Santa Lucia" ,"Tinguian Mountains") var town_name = null
signal _on_town_entered()

func _on_TownArea_body_entered(body):
	emit_signal("_on_town_entered", town_name)
	
 
