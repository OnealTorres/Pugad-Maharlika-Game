extends Area2D

export (String,"Laoag","Santo Domingo", "Cabugao" ,"Vigan", "Bantay","Santa","Pidigan","San Esteban","Santa Lucia", "Tinguian Mountains", "San Esteban Parish", "Silang House", "Small House", "Big House", "Bell Tower", "Boss Stage")  var place = null
func _on_Entrance_body_entered(body):	
	Portals._set_recent_location(place, $Position2D.global_position)
