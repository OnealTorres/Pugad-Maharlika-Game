extends Node2D

var time_elapsed = 0.0
var block_activated = false
var state =  "attack" #["idle", "avoid", "attack", "strife"]
var prev_state = "attack"
var is_jumping = false

var iterations = 0
var buffer_count = 0
var buffer_iterations = 10
var strife_duration = 0.8 #change to make it harder the lesser the harder
var avoid_duration = 0.6 #change to make it harder the lesser the harder
var combo_cooldown = 300
var combo_iteration = 300
var jumping_direction = null
var is_state_selected = false
var strife_direction = "p"


var block_duration = 1
var skill1_duration = 2.0
var skill2_duration = 2.0

var on_wall = false
var on_floor = true

var current_combo = null

var combos = [
#	[{"attack" : false}],
	[{"attack" : false},{ "block": false}, {"attack": false}],
#	[{"attack" : false}, {"firstSkill" : false}, {"attack": false}, { "block": false}], 
	[{"attack": false}, {"firstSkill" : false}, {"secondSkill" : false}], 
	[{"attack": false}, { "block": false}, {"attack": false}], 
	[{"firstSkill" : false}, {"attack": false}, { "block": false}],
	[{"firstSkill" : false}, {"secondSkill" : false}, {"firstSkill" : false}, { "block": false}], 
	[{"attack": false}, {"secondSkill" : false}, {"firstSkill" : false}], 
	[{"secondSkill" : false}, {"firstSkill" : false}], 
	]

var combo_lenght = 0
var ability_executed = 0
var combo_active = false
var combo_sequence = []
var index = 0

#temporary DONT FORGET TO DELETE
func _ready():
	get_parent().attacker = "player2"
	get_parent().opponent = "player"
	get_parent().opponent = "player"
	get_parent().btright = "bui_right"
	get_parent().btleft = "bui_left"
	get_parent().btblock = "bblock"
	get_parent().btattack = "battack"
	get_parent().btspecial = "bspecial"
	get_parent().btultimate = "bultimate"
	get_parent().btjump = "bui_up"
	get_parent().get_node("HurtBox").disabled = true
	get_parent().get_node("HurtBox2").disabled = false
	if get_parent().is_in_group("player"):
		get_parent().remove_from_group("player")
	# Add the node to the new group
	get_parent().add_to_group("player2")
	randomize()
		
	
func run_ai(raycast_right, raycast_left, is_on_floor, delta):
	if $WallDetectorLeft.is_colliding() or $WallDetectorRight.is_colliding():
		on_wall = true
	else:
		on_wall = false
		
	if (get_parent().is_facing_right and $WallDetectorLeft.is_colliding() and raycast_left.is_colliding()) or (not get_parent().is_facing_right and $WallDetectorRight.is_colliding() and raycast_right.is_colliding()):
		prev_state = state
		time_elapsed = 0.0
		state = "avoid"
		is_state_selected = true

	
	if block_activated:
		if time_elapsed <= block_duration:
			time_elapsed += delta
			get_parent().skill_press = "b"  # Block
		else:
			time_elapsed = 0.0
			get_parent().skill_press = "0"
			block_activated = false
	else:
		if not is_state_selected:
			prev_state = state
			is_state_selected = true
			var states = ["strife", "avoid", "attack"]
			
			while state == prev_state:
				state = states[randi() % states.size()]
		
		if state == "strife" and time_elapsed <= strife_duration :
			time_elapsed += delta
			execute_strife(raycast_right, raycast_left, is_on_floor, delta)
			
		elif  state == "strife" and time_elapsed > strife_duration:
			time_elapsed = 0.0
			is_state_selected = false
		
		
		if  state == "avoid" and time_elapsed <= avoid_duration:
			time_elapsed += delta
			execute_avoid(raycast_right, raycast_left, is_on_floor, delta)
			
		elif state == "avoid" and time_elapsed > avoid_duration:
			time_elapsed = 0.0
			is_state_selected = false
				
			
		if state == "attack":
			if execute_attack(raycast_right, raycast_left, is_on_floor, delta):
				is_state_selected = false
				


func execute_attack(raycast_right, raycast_left, is_on_floor, delta):
	if get_parent().is_facing_right and not raycast_right.is_colliding() and not raycast_left.is_colliding():
		get_parent().btn_press = "r"
	elif not get_parent().is_facing_right and not raycast_right.is_colliding() and not raycast_left.is_colliding():
		get_parent().btn_press = "l"
	else:
		get_parent().btn_press = "0"
		
		if combo_iteration >= combo_cooldown:
			
			if not combo_active:
				
				var index = randi() % combos.size()
				
				while index == 2:
					if get_parent().health > 30:
						index = randi() % combos.size()
					else:
						break 
						
				current_combo = combos[index].duplicate(true)

			var ability = current_combo[index]
			combo_active = true
			for ability_key in ability: #only gets the current ability to execute
				if not ability[ability_key]:
					
					if ability_key == "attack":
						if attack():
							ability[ability_key] = true
							index += 1
						
					elif ability_key == "block":
						if block():
							index += 1
							ability[ability_key] = true
							
					elif ability_key == "firstSkill":
						if firstSkill():
							index += 1
							ability[ability_key] = true
							
					elif ability_key == "secondSkill":
						if secondSkill():
							index += 1
							ability[ability_key] = true
			
			
			var completed = true
			for combo in current_combo:
				for ability_key in combo:
					if not combo[ability_key]:
						completed = false
			
			if completed:
				index = 0
				completed = false
				current_combo = reset_combo(current_combo)
				combo_active = false
				return true
				combo_iteration = 0
				
			return false
			
		else:
			combo_iteration += 1
			
func execute_avoid(raycast_right, raycast_left, is_on_floor, delta):
	
	if state == "avoid" and is_jumping and iterations <= 30:
			
			if iterations <10:
				get_parent().btn_press = "u"
				iterations +=1
			elif iterations <29:
				get_parent().btn_press = jumping_direction
				iterations +=1
			else:
				is_jumping = false
				iterations =0
			
			return 
			
	if on_wall and is_on_floor and (raycast_right.is_colliding() or raycast_left.is_colliding()) and not is_jumping:
		
		if  get_parent().is_facing_right  :
			jumping_direction = "r"
		
		elif  not get_parent().is_facing_right :
			jumping_direction = "l"
			
		is_jumping = true
		
	elif get_parent().is_facing_right and raycast_left.is_colliding():
		get_parent().btn_press = "l"
		
	elif not get_parent().is_facing_right and raycast_right.is_colliding():
		get_parent().btn_press = "r"
		
	else:
		get_parent().btn_press = "0"
	
func execute_strife(raycast_right, raycast_left, is_on_floor, delta):

	if strife_direction == "p":
		
		if get_parent().is_facing_right and not raycast_right.is_colliding() and not raycast_left.is_colliding():
			get_parent().btn_press = "r"
		elif not get_parent().is_facing_right and not raycast_right.is_colliding() and not raycast_left.is_colliding():
			get_parent().btn_press = "l"
		else:
			strife_direction = "w"
	elif strife_direction == "w":
		
		if get_parent().is_facing_right and not $WallDetectorLeft.is_colliding():
			get_parent().btn_press = "l"
		elif not get_parent().is_facing_right and not $WallDetectorRight.is_colliding():
			get_parent().btn_press = "r"
		else:
			strife_direction = "p"

				
func attack():
	if buffer_count >= buffer_iterations:
			
		if iterations <= 100:
			iterations += 1
			get_parent().skill_press = "a"
			return false
		else:
			iterations = 0
			get_parent().skill_press = "0"
			buffer_count = 0
			return true
			
	buffer_count += 1

func block():

		if iterations <= 2:
			iterations += 1
			block_activated = true
			Tracker.set_is_attacking(false)
			return false
		else:
			iterations = 0
			buffer_count = 0
			return true

		
func firstSkill():
	
		if iterations <= 20:
			iterations += 1
			get_parent().skill_press = "s"
			buffer_count = 0
			return false
		else:
			iterations = 0
			get_parent().skill_press = "0"
			return true

func secondSkill():
	
		if iterations <= 20:
			iterations += 1
			get_parent().skill_press = "ult"
			buffer_count = 0
			return false
		else:
			iterations = 0
			get_parent().skill_press = "0"
			return true
	

	
func reset_combo(combo):
	for combos in combo:
		for com in combos :
			combos[com] = false
		
		
	return combo
