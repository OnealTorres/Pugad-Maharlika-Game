extends Node2D

# Define a custom signal
signal button_pressed(button_name)
signal skill_pressed(skill_name)

# Declare a Timer variable
var timer

var health = GlobalFighterSelection.player_health
var is_jumping = GlobalFighterSelection.is_jumping
var ultimate_is_available = GlobalFighterSelection.ultimate_is_available
var special_is_on_cooldown = GlobalFighterSelection.special_is_on_cooldown
var isAttacking = GlobalFighterSelection.isAttacking
var isonSkill = GlobalFighterSelection.isonSkill
var isonUlt = GlobalFighterSelection.isonUlt
var special_cooldown_timer = GlobalFighterSelection.special_cooldown_timer
var is_injured = GlobalFighterSelection.is_injured

var used_ult = false
var used_ult_visual = false

func update_conditions():
	health = GlobalFighterSelection.player_health
	is_jumping = GlobalFighterSelection.is_jumping
	ultimate_is_available = GlobalFighterSelection.ultimate_is_available
	special_is_on_cooldown = GlobalFighterSelection.special_is_on_cooldown
	isAttacking = GlobalFighterSelection.isAttacking
	isonSkill = GlobalFighterSelection.isonSkill
	isonUlt = GlobalFighterSelection.isonUlt
	special_cooldown_timer = GlobalFighterSelection.special_cooldown_timer
	is_injured = GlobalFighterSelection.is_injured
	
func _ready():
	# Initialize the Timer and add it as a child to the current node
	timer = Timer.new()
	timer.wait_time = 0.01  # Set the delay to 0.1 seconds
	timer.one_shot = true  # The timer will only run once
	timer.connect("timeout", self, "_on_timer_timeout")  # Connect the timeout signal
	add_child(timer)  # Add the timer to the scene
	update_conditions()

var cooldown_active = false

func _process(delta):
	update_conditions()
	# Special skill cooldown management
	if special_cooldown_timer == 0:
		$skill.visible = true
		$skill_pressed.visible = false
		$skill_cooldown.visible = false
	if special_is_on_cooldown:
		$skill.visible = false
		$skill_pressed.visible = false
		$skill_cooldown.visible = true
		
		special_cooldown_timer += delta
		
		# Update the cooldown text based on the elapsed time
		var remaining_time = (special_cooldown_timer - 5) * -1
		if remaining_time >= 5:
			$skill.visible = true
			$skill_pressed.visible = false
			$skill_cooldown.visible = false
		else:
			var remaining_time_text = str(int(remaining_time))
			
			$skill_cooldown/skill_cooldown_text.text = remaining_time_text 
	
	if (health <= 50 and used_ult_visual == false):
		$ultimate_available.visible = true
		$ultimate_pressed.visible = false
		$ultimate_unavailable.visible = false
		$ultimate_used.visible = false
		used_ult_visual = true
		
	if isAttacking or isonSkill or isonUlt or is_jumping or is_injured:
		$block.modulate = Color(1, 1, 1, 0.5)
	else:
		$block.modulate = Color(1, 1, 1, 1)
	
		
func _on_Up_pressed():
	$down.visible = true
	$center.visible = false
	emit_signal("button_pressed", "u")

func _on_Right_pressed():
	$down.visible = true
	$center.visible = false
	emit_signal("button_pressed", "r")

func _on_Left_pressed():
	$down.visible = true
	$center.visible = false
	emit_signal("button_pressed", "l")

func _on_Down_pressed():
	$down.visible = true
	$center.visible = false
	emit_signal("button_pressed", "d")

func _on_Up_released():
	$down.visible = false
	$center.visible = true
	emit_signal("button_pressed", "0")

func _on_Right_released():
	$down.visible = false
	$center.visible = true
	emit_signal("button_pressed", "0")

func _on_Left_released():
	$down.visible = false
	$center.visible = true
	emit_signal("button_pressed", "0")

func _on_Down_released():
	$down.visible = false
	$center.visible = true
	emit_signal("button_pressed", "0")

# This function will be called when the timer times out
func _on_timer_timeout():
	# Check if the last pressed button was UpRight or UpLeft to emit the correct signal
	if $upright.visible:
		emit_signal("button_pressed", "r")  # Emit "r" after the delay for UpRight
	elif $upleft.visible:
		emit_signal("button_pressed", "l")  # Emit "l" after the delay for UpLeft

#----------------------------------------------------------------------------Attacks
func _on_Attack_pressed():
	if is_injured:
		return
	$attack.visible = false
	$attack_pressed.visible = true
	emit_signal("skill_pressed", "a")
	
func _on_Attack_released():
	if is_injured:
		return
	$attack.visible = true
	$attack_pressed.visible = false
	
func _on_Block_pressed():
	if isAttacking or isonSkill or isonUlt or is_jumping or is_injured:
		return
	if not isAttacking:
		$block.visible = false
		$block_pressed.visible = true
		emit_signal("skill_pressed", "b")
		update_conditions()
	
func _on_Block_released():
	if isAttacking or isonSkill or isonUlt or is_jumping or is_injured:
		return
	if not isAttacking:
		$block.visible = true
		$block_pressed.visible = false
		emit_signal("skill_pressed", "0")
		update_conditions()
	
func _on_Skill_pressed():
	if not special_is_on_cooldown and not is_jumping and not isonUlt and not isAttacking or is_injured:
		$skill.visible = false
		$skill_pressed.visible = true
		$skill_cooldown.visible = false
		update_conditions()
func _on_Skill_released():
	if not special_is_on_cooldown and not is_jumping and not isonUlt and not isAttacking or is_injured:
		$skill.visible = false
		$skill_pressed.visible = false
		
		emit_signal("skill_pressed", "s")  # Emit the signal for the skill
		$skill_cooldown.visible = true
		special_cooldown_timer = 0.0  # Reset the cooldown value
		update_conditions()
func _on_Ultimate_pressed():
	if health <= 50 and used_ult == false and not is_jumping and not isonSkill and not isAttacking or is_injured:
		$ultimate_available.visible = false
		$ultimate_pressed.visible = true
		$ultimate_unavailable.visible = false
		$ultimate_used.visible = false
		update_conditions()
func _on_Ultimate_released():
	if health <= 50 and used_ult == false and not is_jumping and not isonSkill and not isAttacking or is_injured:
		$ultimate_available.visible = false
		$ultimate_pressed.visible = false
		$ultimate_unavailable.visible = false
		$ultimate_used.visible = true
		emit_signal("skill_pressed", "ult")  # Emit the signal for the skill
		used_ult = true
		update_conditions()
