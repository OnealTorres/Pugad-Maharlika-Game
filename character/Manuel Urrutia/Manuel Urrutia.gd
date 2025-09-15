extends Node2D

func handle_attacks(delta):
	# Track the time since the last attack button press
	get_parent().last_attack_time += delta

	# Check if the player has missed the combo window (0.5 seconds)
	if get_parent().last_attack_time >= 0.5:
		get_parent().combo_step = 0  # Reset combo step if the time exceeds 0.5 seconds
		
	if get_parent().is_blocking:
		return  # Prevent attacks while blocking
		
	if get_parent().is_stunned or get_parent().is_blocking or get_parent().isonSkill:
		return  # Don't process any input if stunned		
	
	# Handle regular attacks
	if (Input.is_action_just_pressed(get_parent().btattack) or get_parent().skill_press == "a") and not get_parent().is_on_cooldown and ( not get_parent().isonSkill and not get_parent().isonUlt) and get_parent().attack_button_press_timer <= 0:
		# Reset last attack time when the player presses the attack button
		get_parent().last_attack_time = 0.0

		if get_parent().combo_step < 3:
			get_parent().combo_step += 1
			get_parent().combo_timer = 0.0  # Reset the combo timer

			# Handle the combo attacks
			if get_parent().combo_step == 1:
				GlobalSoundEffects.sfx_play("sword1")
				get_parent().current_attack_damage = 5
				get_parent().projectile_type = "medium"
				if get_parent().health == 1:
					get_parent().status_effect = "critical"  # Apply stun effect to the 
				else:
					get_parent().status_effect = ""  # Apply stun effect to the 
				start_attack("attack1")
				
			elif get_parent().combo_step == 2:
				GlobalSoundEffects.sfx_play("sword2")
				get_parent().current_attack_damage = 5
				get_parent().projectile_type = "medium"
				if get_parent().health == 1:
					get_parent().status_effect = "critical"  # Apply stun effect to the 
				else:
					get_parent().status_effect = ""  # Apply stun effect to the 
				start_attack("attack2")
			elif get_parent().combo_step == 3:
				GlobalSoundEffects.sfx_play("sword3")
				get_parent().current_attack_damage = 5
				get_parent().projectile_type = "medium"
				if get_parent().health == 1:
					get_parent().status_effect = "critical"  # Apply stun effect to the 
				else:
					get_parent().status_effect = ""  # Apply stun effect to the 
				get_parent().is_on_cooldown = true  # Start cooldown after the third attack
				start_attack("attack3")
		# Reset the cooldown timer for the button press
		get_parent().attack_button_press_timer = get_parent().attack_button_cooldown
		get_parent().skill_press = "0"

	# Handle special skill activation
	if (Input.is_action_just_pressed(get_parent().btspecial) or get_parent().skill_press == "s") and (not get_parent().special_is_on_cooldown and not get_parent().is_jumping) and ( not get_parent().isAttacking and not get_parent().isonUlt):
		GlobalSoundEffects.sfx_play("punch")
		get_parent().current_attack_damage = 20
		get_parent().projectile_type = "blast"
		if get_parent().health == 1:
			get_parent().status_effect = "critical"  # Apply stun effect to the 
		else:
			get_parent().status_effect = ""  # Apply stun effect to the 
		# Start the special skill cooldown
		get_parent().special_is_on_cooldown = true
		start_attack("special")
		get_parent().skill_press = "0"
		get_parent().update_health_bar()

	# Handle ultimate skill activation (HP < 50% and can only be used once)
	if (Input.is_action_just_pressed(get_parent().btultimate) or get_parent().skill_press == "ult") and (get_parent().ultimate_is_available and not get_parent().ultimate_is_on_cooldown) and not get_parent().is_jumping and ( not get_parent().isonSkill and not get_parent().isAttacking) and get_parent().ultimate_is_available:
		if get_parent().health <= 50:  # Player HP must be below 50%
						# Ensure music and sound effects are not paused
			get_tree().paused = true
			get_parent().get_parent().get_node("DpadFighting").pause_mode = Node.PAUSE_MODE_PROCESS
			$"../UltEffect".pause_mode = Node.PAUSE_MODE_PROCESS
			$"../AnimatedSprite".pause_mode = Node.PAUSE_MODE_PROCESS
			get_parent().get_node("UltEffect").visible = true
			get_parent().get_node("UltEffect").play("ult")
			get_parent().get_node("AnimatedSprite").play("victory")
			GlobalMusic.stream_paused = false
			GlobalSoundEffects.stream_paused = false
			yield(get_parent().get_node("UltEffect"),"animation_finished")
			yield(get_tree().create_timer(0.3), "timeout")
			get_tree().paused = false
			get_parent().skill_press = "0"
			get_parent().current_attack_damage = 0  # Example ultimate skill damage
			get_parent().apply_invincible(10)
			get_parent().projectile_type = "small"  # Example ultimate projectile
			get_parent().status_effect = ""  # Apply stun effect to the 
			get_parent().health = 1
			get_parent().ultimate_is_available = false  # Ultimate can only be used once
			get_parent().ultimate_is_on_cooldown = true  # Optionally put the ultimate on cooldown
			start_attack("ultimate")
			get_parent().update_health_bar()
	get_parent().skill_press = "0"
			

func start_attack(attack_name):
	if attack_name == "attack1" or attack_name == "attack2" or attack_name == "attack3":
		get_parent().isAttacking = true
		get_parent().update_health_bar()
		get_parent().pspeed = 500
		get_parent().lifespan = 0.1#0.3 for dash attacks or bullets
		get_parent().shoot_projectile()
		get_parent().get_node("AnimatedSprite").play(attack_name)
		
	get_parent().attack_timer = 0.0
	if attack_name == "special":
		get_parent().pspeed = 1000
		get_parent().lifespan = 0.3 #0.3 for dash attacks or bullets
		get_parent().shoot_projectile()
		get_parent().get_node("AnimatedSprite").play(attack_name)
	# Play the animation for the attack
	
	if attack_name == "ultimate":
		# Ultimate attack logic
		get_parent().get_node("AnimatedSprite").play(attack_name)
#		get_parent().shoot_projectile_multiple_times(6, 0.2)  # Shoot 6 projectiles with a delay of 0.2 seconds

	if (attack_name == "special" or attack_name == "ultimate"):
		if attack_name == "special":
			get_parent().dash = 1000
			get_parent().isonSkill = true
		if attack_name == "ultimate":
			get_parent().dash = 0
			get_parent().isonUlt = true
			get_parent().ultimate_is_available = false
		get_parent().update_health_bar()
		# For special or ultimate, ensure no input is allowed until the animation finishes
		yield(get_parent().get_node("AnimatedSprite"), "animation_finished")
		
		# Once animation is finished, end the attack and allow other actions
		get_parent().isonSkill = false
		get_parent().isonUlt = false
		get_parent().update_health_bar()
		if get_parent().attacker == "player":
			Fighter_Signals.player_end_attack()
		
		
	else:
		# For regular attacks, manage attack timing with the attack cooldown
		get_parent().attack_timer = 0.0
	get_parent().pspeed = 500
	get_parent().lifespan = 0.1 #0.3 for dash attacks or bullets
	yield(get_parent().get_node("AnimatedSprite"), "animation_finished")
	get_parent().update_health_bar()
