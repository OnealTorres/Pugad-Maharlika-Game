extends YSort

# Function to handle enabling/disabling NPC movement in the YSort node
#func _ready():
#	# Get the VisibilityNotifier2D for this YSort node
#	var visibility_notifier = $VisibilityNotifier2D
#
#	# Ensure the visibility notifier exists and connect its signals
#	if visibility_notifier:
#		visibility_notifier.connect("viewport_entered", self, "_on_viewport_entered")
#		visibility_notifier.connect("viewport_exited", self, "_on_viewport_exited")
#	else:
#		print("Error: VisibilityNotifier2D not found in YSort node")

# When the player's camera enters the viewport, enable NPC movement
#func _on_viewport_entered(camera):
#	print("Player Entered")
#	# Loop through all NPC children and enable movement
#	for npc in get_children():
#		if npc.has_method("enable_movement"):  # Ensure the NPC has this method
#			npc.enable_movement()

# When the player's camera exits the viewport, disable NPC movement
#func _on_viewport_exited(camera):
#	print("Player Untered")
#	# Loop through all NPC children and disable movement
#	for npc in get_children():
#		if npc.has_method("disable_movement"):  # Ensure the NPC has this method
#			npc.disable_movement()


func _on_VisibilityNotifier2D_viewport_entered(viewport):
	print("Player Entered")
	# Loop through all NPC children and enable movement
	for npc in get_children():
		if npc.has_method("enable_movement"):  # Ensure the NPC has this method
			npc.enable_movement()


func _on_VisibilityNotifier2D_viewport_exited(viewport):
	print("Player Untered")
	# Loop through all NPC children and disable movement
	for npc in get_children():
		if npc.has_method("disable_movement"):  # Ensure the NPC has this method
			npc.disable_movement()
