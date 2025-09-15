
extends KinematicBody2D

var player_pos = "down"
# movement spd
var speed = 100
var velocity = Vector2()
var latest = "down"
var is_interacted = false
var is_paused_state = true
var time = 0 
var elapsed = 0
var state_duration = 0
var rand_pause_duration =  2
var npc_position = {"left": true, "right": false, "up": false, "down": true}
var opposite = {"left": "right", "right": "left", "up": "down", "down": "up"}

export var enable_Roaming = true
export(String, "Lolo", "Lola", "Totoy", "Nene", "Manong", "Manang", "Tinguan Tribemen", "Totoy2") var type = "Lolo"
export(String, "Joyful", "Cool", "Cold", "Love", "Broken","Prideful","Friendly","Impressed", "Kid", "Greedy", "Church", "Custom", "NPC Quest 1") var mood = "Joyful"
export (String, "up", "down", "left side", "right side", "idle")var npc_face = "up" 
export var moving_duration = 1

# NPC movement state variables
var is_moving = false
var is_in_viewport = false


func _ready():
	#removes the temporary sprite
	$TempSprite.visible = false
	
	#displaying the seleceted npc
	get_node(type).visible = true
	
	#setting the mood and name for the npc
	$DialogueBox._set_mood(mood)
	$DialogueBox._set_character_name(type)
	
	# Preload and instance the PlayerDetector scene
	var player_detector_instance = get_node("PlayerDetector")
	
	# Connect the custom signal to a method in this script
	player_detector_instance.connect("npc_move", self, "_on_player_entered")
	player_detector_instance.connect("npc_exited", self, "_on_player_exited")
	
	update_npc_face()
	
	# Create a new VisibilityNotifier2D instance
	var new_notifier = VisibilityNotifier2D.new()

	# Set the rect for the VisibilityNotifier2D so it can detect visibility within this area
	new_notifier.rect = Rect2(Vector2(-50, -50), Vector2(100, 100))

	# Connect the signals to the desired functions
	new_notifier.connect("viewport_entered", self, "enable_movement")
	new_notifier.connect("viewport_exited", self, "disable_movement")

	# Add the VisibilityNotifier2D to the current node
	add_child(new_notifier)
	
func _on_player_entered(pos):
	Tracker._update_interacting(true)
	# Stores recent interaction with NPC
	Tracker._set_recent_interaction(name)
	
	#gets the player position and sets the position animation to idle according the player position
	player_pos = pos
	get_node(type).animation = "idle_"+pos
	is_interacted = true
	is_moving = false
	
	#displays the dialoguebox when player entered
	if has_node("DialogueBox"):
		$DialogueBox._pop_up()
	
func _on_player_exited():
	Tracker._update_interacting(false)
	#removes the dialoguebox
	is_interacted = false
	is_moving = true
	if has_node("DialogueBox"):
		$DialogueBox._pop_out()

# Makes the NPC movement to True
func enable_movement(viewport):
	#print("NPC movement enabled")
	is_moving = true
	is_in_viewport = true	
# Disables NPC movement 
func disable_movement(viewport):
	#print("NPC movement thisnabled")
	is_moving = false
	is_in_viewport = false

func _physics_process(delta):
	if not is_in_viewport:
		return

	# Check if NPC move
	if is_moving:
		#checks if the current state if paused then if paused set it to randomized integer
		if is_paused_state:
			state_duration = rand_pause_duration
		#is not paused then set the moving duration (moving duration = range)
		else:
			state_duration = moving_duration
			
		if time == 0:
			time = delta
			elapsed = delta
		elif (elapsed - time) >= state_duration:
			is_paused_state = !is_paused_state
			time = 0
			elapsed = 0

			if !is_paused_state:
				var possible = []
				for key in npc_position:
					if npc_position[key] == true:
						possible.append(key)
						
				latest = possible[randi() % possible.size()]

				npc_position[opposite[latest]] = !npc_position[opposite[latest]]
				npc_position[latest] = !npc_position[latest]
			else:
				rand_pause_duration = randi() % 5
		else:
			if !is_interacted:
				elapsed += delta

			if is_paused_state:
				handleMovement("idle_" ,latest)
			else:
				handleMovement("walk_" ,latest)	
	else:
		#Reset the velocity to Zero if character is not moving
		velocity = Vector2.ZERO
		move_and_slide(velocity)
		#pass

# Function to handle the Movement and animation
func handleMovement(state, direction):
	velocity = Vector2()
	
	if direction == "up" and state == "walk_":
		get_node(type).animation = "walk_up"
		velocity.y -= 1

	elif direction == "down" and state == "walk_":
		get_node(type).animation = "walk_down"
		velocity.y += 1

	elif direction == "left" and state == "walk_":
		get_node(type).animation = "walk_left"
		velocity.x -= 1

	elif direction == "right" and state == "walk_":
		get_node(type).animation = "walk_right"
		velocity.x += 1

	elif state == "idle_":
		get_node(type).animation = state+direction
		

	velocity = velocity.normalized()
	move_and_slide(velocity * speed)

# This Function creates custom 	Script in where if the NPC is not moving it can control where it should initially face
func update_npc_face():
	var npc_node = get_node(type)
	if npc_node is AnimatedSprite:
#		print("NPC Node found:", npc_node)
#		print("NPC Face direction:", npc_face)
		match npc_face:
			"up" :
				get_node(type).animation = "idle_up"
			"down":
				get_node(type).animation = "idle_down"
			"left_side":
				get_node(type).animation = "idle_left"
			"right_side":
				get_node(type).animation = "idle_right"
			"idle":
				get_node(type).animation = "idle_" + latest 
		#aprint("Current animation:", npc_node.animation)
	else:
		print("Error: Animation Node not found! Property or Something must have the wrong type check code")

# Setter for the NPC_Face
func _set_npc_face(value):
	npc_face = value
	update_npc_face()
