extends KinematicBody2D

signal player_attacking_signal
#all animations are facing right by default
var movement = Vector2()
var up = Vector2(0, -1)
var speed = 1000
var jump_force = -2700
var gravity = 10000
var is_jumping = false
var is_facing_right = true  # Track the direction the player is facing
var last_detected_direction = "right"  # Track the last detected enemy direction
var health = 100  # Player health
var is_dead = false  # Track if the player is dead
var is_injured = false  # Track if the player is currently injured
var is_blocking = false  # Track if the player is blocking
var knockback_speed = 400  # Speed of the knockback
var knockback_duration = 0.7  # Duration of the knockback effect
var knockback_timer = 0.0  # Timer to track the knockback duration
var knockback_direction = Vector2()  # Direction of the knockback
var onfloor = true
var dash = 500

var current_attack_damage = 0  # Track current attack damage
var isAttacking = false
var isonSkill = false
var isonUlt = false
var attack_cooldown = 0.3
var attack_timer = 0.0
var combo_step = 0  # Track the current step in the combo
var combo_reset_time = 1  # Time to reset the combo
var combo_timer = 0.0  # Timer to manage combo timing
var last_attack_time = 0.0  # Tracks the time since the last attack button press
var cooldown_start_delay = 0.5  # Delay before starting the cooldown timer after stopping the attack
var projectile_type = ""

var is_on_cooldown = false  # Track whether the player is on cooldown
var cooldown_timer = 0.0  # Timer to track cooldown duration
var cooldown_duration = 1.0  # Duration of the cooldown period (adjust as needed)

var attacker = "player"  

var special_cooldown_duration = 5.0  # Special skill cooldown in seconds
var special_cooldown_timer = 0.0  # Timer to track special skill cooldown
var special_is_on_cooldown = false  # Flag to check if special skill is on cooldown

var ultimate_cooldown_duration = 5.0  # Optional cooldown if you want, otherwise just remove
var ultimate_cooldown_timer = 0.0
var ultimate_is_on_cooldown = false  # To prevent ultimate spamming
var ultimate_is_available = true  # Ultimate skill is available by default
# Preload the projectile scene
var hitbox = preload("res://character/Hitbox/attack.tscn")
var player_is_attacking = false

#Status effect additional variables
var status_effect = ""
var invincible_active = false
var damage_multiplier = 1
var is_stunned = false  # Variable to track if the player is stunned
var current_action = ""  # Track any current action (e.g., "attack", "move")
var queued_input = null  # Variable to track queued inputs
var is_critical_next_attack = false
var armor_active = false
var armor_timer = 0.0
var invincible_timer = 0.0
var is_knockbacked = false
var agility_active = false
var agility_timer = 0.0

var invis_active = false
var invis_timer = 0.0

#Changables for Smart Enemy
var opponent = "player2"

var testdamage = "test_damage"

var btright = "ui_right"
var btleft = "ui_left"
var btblock = "block"
var btattack = "attack"
var btspecial = "special"
var btultimate = "ultimate"
var btjump = "ui_up"

var fight_start_delay = 3.3  # 3-second delay before the fight starts
var fight_started = false  # Boolean to track if the fight has started
var delay_timer = 0.0  # Timer to track the delay

var btn_press = "0"
var skill_press = "0"
var hit_success = ""

var attack_button_press_timer = 0.0  # Timer to track the cooldown between presses
var attack_button_cooldown = 0.3  # Set the cooldown to 0.3 seconds

var pspeed = 500  # Default speed
var lifespan = 0.1  # Lifespan before projectile gets destroyed

func update_health_bar():
	if GlobalHealth.player_health_bar or GlobalHealth.enemy_health_bar:
		if attacker == "player2":
			GlobalHealth.enemy_health_bar.value = health
		if attacker == "player":
			if GlobalFighterSelection.get_is_skin_on():
				GlobalHealth.player_health_bar.max_value = 125
			else:
				GlobalHealth.player_health_bar.max_value = 100
			GlobalHealth.player_health_bar.value = health
			GlobalFighterSelection.player_health = health
			GlobalFighterSelection.is_jumping = is_jumping
			GlobalFighterSelection.ultimate_is_available = ultimate_is_available
			GlobalFighterSelection.special_is_on_cooldown = special_is_on_cooldown
			GlobalFighterSelection.special_cooldown_timer = special_cooldown_timer
			GlobalFighterSelection.isAttacking = isAttacking
			GlobalFighterSelection.isonSkill = isonSkill
			GlobalFighterSelection.isonUlt = isonUlt
			GlobalFighterSelection.is_injured = is_injured
		hit_success = GlobalFighterSelection.hitsuccess

func _ready():
	#For skins
	if attacker == "player":
		if GlobalFighterSelection.selected_player_name == "Diego Silang" and not GlobalFighterSelection.get_is_skin_on(): #@name@3
			$AnimatedSprite.frames = load("res://character/Character Skins/Diego Silang.tres")
		elif GlobalFighterSelection.selected_player_name == "Diego Silang" and GlobalFighterSelection.get_is_skin_on(): #@name@3
			$AnimatedSprite.frames = load("res://character/Character Skins/Diego Silang Maharlika.tres")
			health = 125
		elif GlobalFighterSelection.selected_player_name == "Gabriela Silang" and not GlobalFighterSelection.get_is_skin_on(): #@name@3
			$AnimatedSprite.frames = load("res://character/Character Skins/Gabriela Silang.tres")
		elif GlobalFighterSelection.selected_player_name == "Gabriela Silang" and GlobalFighterSelection.get_is_skin_on(): #@name@3
			$AnimatedSprite.frames = load("res://character/Character Skins/Gabriela Silang Maharlika.tres")
			health = 125
	# Connect the animation_finished signal from the AnimatedSprite node
	$AnimatedSprite.connect("animation_finished", self, "_on_animation_finished")
	$UltEffect.connect("animation_finished", self, "_on_animation_finished")
	if attacker == "player2":
		opponent = "player"
		btright = "bui_right"
		btleft = "bui_left"
		btblock = "bblock"
		btattack = "battack"
		btspecial = "bspecial"
		btultimate = "bultimate"
		btjump = "bui_up"
		if GlobalFighterSelection.selected_enemy_name == GlobalFighterSelection.selected_player_name:
			$AnimatedSprite.modulate = Color(0.5, 0.5, 1, 1)
	# Enable RayCast2D nodes
	
	$DetectRight.enabled = true
	$DetectLeft.enabled = true
	$DetectRight2.enabled = true
	$DetectLeft2.enabled = true
	
	update_health_bar()

func _process(delta):	
	update_health_bar()
	if has_node("EnemyStateMachine"):
		$EnemyStateMachine.run_ai($DetectRight, $DetectLeft,is_on_floor(),delta)
	if not fight_started:
		if opponent == "player2":
			last_detected_direction == "right"
			check_raycasts()
			$AnimatedSprite.flip_h = false
			$AnimatedSprite.play("victory")
		else:
			last_detected_direction == "left"
			check_raycasts()
			$AnimatedSprite.flip_h = true
			$AnimatedSprite.play("victory")
		delay_timer += delta
		if delay_timer >= fight_start_delay:
			fight_started = true
		else:
			return  # Do not process anything until the fight has started
		
	if is_stunned and not is_dead:
		$AnimatedSprite.modulate = Color(1.1, 1.1, 1.1, 1)  # Set to yellow
		if attacker == "player2":
			if GlobalFighterSelection.selected_enemy_name == GlobalFighterSelection.selected_player_name:
				$AnimatedSprite.modulate = Color(0.6, 0.6, 1, 1)
		$Effects.visible = true
	else:
		$AnimatedSprite.modulate = Color(1, 1, 1, 1)
		if attacker == "player2":
			if GlobalFighterSelection.selected_enemy_name == GlobalFighterSelection.selected_player_name:
				$AnimatedSprite.modulate = Color(0.5, 0.5, 1, 1)
		$Effects.visible = false
	
	if attack_button_press_timer > 0:
		attack_button_press_timer -= delta  # Decrease the timer over time
		
	if invincible_active:
		$AnimatedSprite.modulate = Color(1.4, 1.4, 1.4, 1)
		invincible_timer -= delta
		if invincible_timer <= 0:
			invincible_active = false
			damage_multiplier = 1  # Reset damage multiplier to normal
			
	if armor_active:
		armor_timer -= delta
		$AnimatedSprite.modulate = Color(0.68, 0.81, 0.99, 1)
		if armor_timer <= 0:
			armor_active = false
			damage_multiplier = 1  # Reset damage multiplier to normal
	
	if agility_active:
		speed = 2000
		jump_force = -2800
	
	if agility_active:
		agility_timer -= delta
		if agility_timer <= 0:
			agility_active = false
			speed = 1000
			jump_force = -2500
	
	if invis_active:
		invis_timer -= delta
		if invis_timer <= 0:
			invis_active = false
			$AnimatedSprite.visible = true
	
	if invis_active:
		$AnimatedSprite.modulate.a = 0.30  # Set to 20% opacity
	else:
		$AnimatedSprite.modulate.a = 1.0
	
		# Attack timer management
	if isAttacking:
		attack_timer += delta
		if attack_timer >= attack_cooldown:
			$AnimatedSprite.play("idle")
			isAttacking = false
			if attacker == "player":
				Fighter_Signals.player_end_attack()  # When Diego Silang finishes attacking
	
	# Regular cooldown management
	if is_on_cooldown:
		cooldown_timer += delta
		if cooldown_timer >= cooldown_duration:
			is_on_cooldown = false  # End cooldown
			cooldown_timer = 0.0  # Reset cooldown timer
			

	# Special skill cooldown management
	if special_is_on_cooldown:
		special_cooldown_timer += delta
		if special_cooldown_timer >= special_cooldown_duration:
			special_is_on_cooldown = false  # End special skill cooldown
			special_cooldown_timer = 0.0  # Reset special cooldown timer

	# Ultimate cooldown management (if applicable)
	if ultimate_is_on_cooldown:
		ultimate_cooldown_timer += delta
		if ultimate_cooldown_timer >= ultimate_cooldown_duration:
			ultimate_is_on_cooldown = false  # End ultimate cooldown
			ultimate_cooldown_timer = 0.0  # Reset ultimate cooldown timer
	
	if is_critical_next_attack:
		current_attack_damage *= 2.0  # Double damage
		is_critical_next_attack = false  # Reset the flag after the attack
	
	
	update_health_bar()
	if hit_success == "player" and (attacker == "player") and not is_jumping and not is_dead and not is_knockbacked:
		# Wait until the animation is finished
		# Set the frame to the last frame
		# Wait for 2 seconds
		yield(get_tree().create_timer(0.9), "timeout")
		hit_success = ""
		GlobalFighterSelection.hitsuccess = ""
		return
		
	elif hit_success == "player2" and (attacker == "player2")  and not is_jumping and not is_dead and not is_knockbacked:
		# Wait until the animation is finished
		# Set the frame to the last frame
		# Wait for 2 seconds
		yield(get_tree().create_timer(0.9), "timeout")
		hit_success = ""
		GlobalFighterSelection.hitsuccess = ""
		return
		
	if is_dead:
		# Apply gravity while dead to make the player fall
		movement.y += gravity * delta
		# Handle knockback effect
		handle_knockback(delta)
		movement = move_and_slide(movement, up)
		$AnimatedSprite.play("dying")  # Play ground animation for death
		return  # Stop further processing if the player is dead
	
	if is_stunned and not is_dead:
		if is_jumping == true:
			# Apply gravity to make the player fall
			movement.y += gravity * delta
			movement = move_and_slide(movement, up)
			is_injured = true
			yield(get_tree().create_timer(0.1), "timeout")  # Briefly wait before allowing further actions.
			is_injured = false
			movement.x = 0
		return  # Ignore input if the player is stunned
	
	# Handle blocking
	handle_block(delta)


	if is_blocking:
		
		is_knockbacked = false
		if is_on_floor():
			# If blocking on the ground, prevent any movement or action except blocking
			movement.x = 0
			movement.y = 0
		else:
			# If blocking in the air, allow falling
			movement.y += gravity * delta
		# Move the character while blocking
		movement = move_and_slide(movement, up)
		return  # Stop further processing if blocking


	if is_injured:
		# Apply gravity while injured to make the player fall
		movement.y += gravity * delta
		# Prevent any movement or actions while injured if not blocking
		movement = move_and_slide(movement, up)
		return


	# Reset movement
	if not is_jumping:
		movement.x = 0

	
	# Walking
	if not isAttacking and (not isonSkill and not isonUlt):
			
		if Input.is_action_pressed(btright) or btn_press == "r":
			movement.x = speed
			$AnimatedSprite.flip_h = false
			if is_jumping:
				$AnimatedSprite.play("jump")
			else:
				$AnimatedSprite.play("walk")
		elif Input.is_action_pressed(btleft) or btn_press == "l":
			movement.x = -speed
			$AnimatedSprite.flip_h = true
			if is_jumping:
				$AnimatedSprite.play("jump")
			else:
				$AnimatedSprite.play("walk")
		elif is_on_floor() and not is_jumping:
			$AnimatedSprite.play("idle")

	# Dash
	if isonUlt:
		if last_detected_direction == "left":
			movement.x = dash
			is_facing_right = true
			$AnimatedSprite.flip_h = false
			
		elif last_detected_direction == "right":
			movement.x = -dash
			is_facing_right = false
			$AnimatedSprite.flip_h = true
	if isonSkill:
		if last_detected_direction == "left":
			movement.x = dash
			is_facing_right = true
			$AnimatedSprite.flip_h = false
			
		elif last_detected_direction == "right":
			movement.x = -dash
			is_facing_right = false
			$AnimatedSprite.flip_h = true


	# Jump
	if (Input.is_action_just_pressed(btjump) or btn_press == "u") and (is_on_floor() and not isonSkill):
		GlobalSoundEffects.sfx_play("jump")
		movement.y = jump_force
		if is_facing_right:
			$AnimatedSprite.flip_h = false
		else:
			$AnimatedSprite.flip_h = true
		is_jumping = true
		$AnimatedSprite.play("jump")
		update_facing_direction()
	elif is_jumping and is_on_floor():
		is_jumping = false
		update_facing_direction()
		$AnimatedSprite.play("idle")

	# Attack Handling
	if has_node("Attack"):
		$Attack.handle_attacks(delta)

	# Gravity
	if not is_on_floor():
		movement.y += gravity * delta

	# Move the character
	movement = move_and_slide(movement, up)
	
	# Check RayCast2D detections
	if isonUlt or isonSkill:
		return
	check_raycasts()
	
	# Test damage when pressing "2"
	if Input.is_action_just_pressed(testdamage):
		apply_damage(50, last_detected_direction, "knockback")
	

func apply_damage(amount, attack_direction: String, status_effect: String = ""):
	if is_dead or invincible_active or is_knockbacked:
		return  # Don't apply damage if the player is already dead or invincible
		
	if armor_active:
		damage_multiplier = 0.4
		
	if is_blocking:
		GlobalSoundEffects.sfx_play("block")
		# Check if the attack direction is the same as the blocking direction
		if (attack_direction == "right" and not is_facing_right) or (attack_direction == "left" and is_facing_right):
#			amount = amount * 0.25  # Reduced damage when blocking
			# Ensure health does not go below 1 when blocking
#			health -= amount * damage_multiplier
#			if health < 1:
#				health = 1
			return
		else:
			amount = amount  # Full damage
			health -= amount * damage_multiplier
			update_health_bar()
		
		update_health_bar()
		# If health is 0 or less while blocking, the player dies
		if health <= 0:
			die()
			return
		
		if not is_injured:
			is_injured = true
			# No injured animation while blocking
			yield(get_tree().create_timer(0.5), "timeout")  # Briefly wait before allowing further actions
			is_injured = false
		return
	else:
		GlobalSoundEffects.sfx_play("hit")
	health -= amount * damage_multiplier
	update_health_bar()
	
	# Apply status effects
	if status_effect != "":
		apply_status_effect(status_effect)  # Apply knockback or other status effects
		
	if health > 0:
		is_injured = true
			
		if is_jumping and is_knockbacked:
			movement = Vector2.ZERO  # Stop movement
			$AnimatedSprite.play("injured")  # Play ground animation for death
			start_knockback()  # Start knockback effect
			yield($AnimatedSprite, "animation_finished")
		
		if is_knockbacked:
			start_knockback()
			$AnimatedSprite.play("dying")  # Play ground animation for death
			yield($AnimatedSprite, "animation_finished")
			start_getup_animation()
			yield($AnimatedSprite, "animation_finished")
			
		else:
			$AnimatedSprite.play("injured")  # Play injured animation
			yield($AnimatedSprite, "animation_finished")
			# Set the frame to the last frame
			$AnimatedSprite.frame = $AnimatedSprite.frames.get_frame_count($AnimatedSprite.animation) - 1
			# Wait for 2 seconds
			yield(get_tree().create_timer(0.2), "timeout")
		is_injured = false  # Allow movement again
		is_knockbacked = false	
	else:
		die()


func die():
	if is_dead:
		return  # Already dead

	is_dead = true
	movement = Vector2.ZERO  # Stop movement
	$AnimatedSprite.play("dying")  # Play dying animation
	start_knockback()  # Start knockback effect
	# Start slow-motion effect
	Engine.time_scale = 0.4  # Slow down time to 20% of normal speed (adjust as needed)

	# Wait for the animation to finish
	yield($AnimatedSprite, "animation_finished")
	var timer = get_tree().create_timer(0)  
	# Restore normal time scale after the animation is finished
	Engine.time_scale = 1

func start_getup_animation():
	apply_invincible(1)
	$AnimatedSprite.play("getup")
	is_injured = false
	yield($AnimatedSprite, "animation_finished")
	is_injured = false
func start_knockback():
	if is_dead or is_knockbacked:
		knockback_timer = 0.0
		if is_facing_right:
			knockback_direction = Vector2(-1, 0)
		else:
			knockback_direction = Vector2(1, 0)
		movement = knockback_direction * knockback_speed


func handle_knockback(delta):
	if is_dead:
		knockback_timer += delta
		if knockback_timer >= knockback_duration:
			movement.x = 0  # Stop horizontal movement after knockback duration
			knockback_timer = knockback_duration  # Ensure the timer doesn't exceed the duration
	else:
		knockback_timer = knockback_duration  # Reset the timer if not in the air or dead


func handle_block(delta):
	if (Input.is_action_pressed(btblock) or skill_press == "b") and is_on_floor() and not is_jumping:
		if isAttacking or isonSkill or isonUlt:
			return
		if is_on_cooldown:
			combo_step = 0  # Reset combo step if the time exceeds 0.5 seconds
		if not is_blocking:
			is_blocking = true
			$AnimatedSprite.play("block")  # Play block animation
		update_block_facing_direction()  # Update facing direction when blocking
	else:
		if is_blocking:
			is_blocking = false
			# Play idle or walk animation based on input
			if not is_jumping and not Input.is_action_pressed(btright) and not Input.is_action_pressed(btleft):
				$AnimatedSprite.play("idle")
			else:
				if Input.is_action_pressed(btright) or Input.is_action_pressed(btleft):
					$AnimatedSprite.play("walk")
	
func _on_animation_finished():
	if $AnimatedSprite.animation == "special" or $AnimatedSprite.animation == "ultimate":
		return  # Don't reset for special or ultimate attacks (handled in start_attack)
	
func shoot_projectile_multiple_times(count, interval):
	for i in range(count):
		shoot_projectile()  # Shoot a projectile
		yield(get_tree().create_timer(interval), "timeout")  # Wait for the interval between shots

func shoot_projectile():
	# Instance the projectile
	var projectile = hitbox.instance()

	# Use a Position2D node to set the projectile's starting position
	var projectile_spawn_position = $Position2D.global_position  # Assuming Position2D is a child node of the player
	projectile.position = projectile_spawn_position
	projectile.attacker = attacker
	projectile.attack_type = projectile_type
	
	# Set the projectile's direction and speed based on attack direction
	if is_facing_right:
		projectile.velocity = Vector2(1, 0)  # Default right direction
		projectile.speed = pspeed 
	else:
		projectile.velocity = Vector2(-1, 0)  # Left direction
		projectile.speed = pspeed 
		projectile.scale.x = -1  # Mirror the projectile when facing left

	# Set projectile's lifespan
	projectile.lifespan = lifespan
	
	# Pass the current attack damage and status effect to the projectile
	projectile.projectile_damage = current_attack_damage
	projectile.status_effect = status_effect  # Transfer the status effect (like stun)

	# Add the projectile to the scene tree
	get_parent().add_child(projectile)


# STATUS EFFECTS
#__________________________________________________________________________________________________________________________________
func apply_status_effect(status_type: String):
	match status_type:
		"stun":
			apply_stun()
		"daze":
			apply_daze()
#		"agility":
#			apply_agility(5)
#		"invis":  Can only be applied to the player
#			apply_invis()
#		"armor": Can only be applied to the player
#			apply_armor(5)  # Example: armor lasts for 5 seconds
#		"critical": Can only be applied to the player
#			apply_critical()
#		"invincible":  Can only be applied to the player
#			apply_invincible()
		"knockback":  # Add knockback status
			apply_knockback()  # Call the knockback function

func apply_stun():
	GlobalSoundEffects.sfx_play("stun")
	if is_dead or is_blocking:
		return  # Don't apply status effects if the player is already dead or injured
	
	# Cancel ongoing actions and clear inputs
	interrupt_actions()
	
	is_stunned = true  # Set the player as stunned
	is_injured = true  # Set the player as injured
	
	$AnimatedSprite.play("injured")
	
	# Start the stun timer (2 seconds)
	yield(get_tree().create_timer(2.0), "timeout")

	is_stunned = false  # End the stun state
	is_injured = false  # End the injured state

func apply_daze():
	GlobalSoundEffects.sfx_play("stun")
	if is_dead or is_blocking:
		return  # Don't apply status effects if the player is already dead or injured
	
	# Cancel ongoing actions and clear inputs
	interrupt_actions()
	
	is_stunned = true  # Set the player as stunned
	is_injured = true  # Set the player as injured
	$AnimatedSprite.play("injured")
	
	# Start the stun timer (2 seconds)
	yield(get_tree().create_timer(2.5), "timeout")

	is_stunned = false  # End the stun state
	is_injured = false  # End the injured state

func apply_armor(duration):
	armor_active = true
	armor_timer = duration  # Start the timer
	
func apply_agility(duration):
	agility_active = true
	agility_timer = duration  # Start the timer

func apply_critical():
	is_critical_next_attack = true

func apply_invincible(duration):
	invincible_active = true
	invincible_timer = duration
	
func apply_invis(duration):
	invis_active = true
	invis_timer = duration

func apply_knockback():
	is_knockbacked = true
	
# Function to interrupt and cancel ongoing actions
func interrupt_actions():
	current_action = ""  # Reset any current action (e.g., stop attack/movement)
	queued_input = null  # Clear any queued inputs
	$AnimatedSprite.stop()  # Stop any ongoing animation
	# Additional logic to reset movement, attack, etc.
	# Example: velocity = Vector2.ZERO if you have movement
#__________________________________________________________________________________________________________________________________
# STATUS EFFECTS


func update_facing_direction():
	if last_detected_direction == "right" and not isonSkill:
		is_facing_right = true
		$AnimatedSprite.flip_h = false
	else:
		is_facing_right = false
		$AnimatedSprite.flip_h = true

func update_block_facing_direction():
	# Always face the opponent when blocking
	if last_detected_direction == "right":
		is_facing_right = false
		$AnimatedSprite.flip_h = true
	else:
		is_facing_right = true
		$AnimatedSprite.flip_h = false

func check_raycasts():
	if ($DetectRight.is_colliding() and $DetectRight.get_collider().is_in_group(opponent)) or ($DetectRight2.is_colliding() and $DetectRight2.get_collider().is_in_group(opponent)):
		last_detected_direction = "right"
		is_facing_right = false
		$AnimatedSprite.flip_h = true

	elif ($DetectLeft.is_colliding() and $DetectLeft.get_collider().is_in_group(opponent)) or ($DetectLeft2.is_colliding() and $DetectLeft2.get_collider().is_in_group(opponent)):
		last_detected_direction = "left"
		is_facing_right = true
		$AnimatedSprite.flip_h = false
		

func _on_Hitbox_body_entered(body):
	if body.is_in_group(opponent):
		var attack_direction = "right" if is_facing_right else "left"
		body.apply_damage(current_attack_damage, attack_direction)
	
	
func dpad_btn_press(value):
	btn_press = value
	
func dpad_skill_press(value):
	skill_press = value
