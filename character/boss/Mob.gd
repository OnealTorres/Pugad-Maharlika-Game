extends KinematicBody2D
var speed = 70
var velocity = null
var is_killed = false
var selected_mob = 1

func _physics_process(delta):
	velocity = Vector2()
	velocity.y += 1
	velocity.normalized()
	move_and_slide(velocity * speed)

func _on_VisibilityNotifier2D_viewport_exited(viewport):
	if not is_killed:
		Tracker.set_boss_heart()
		queue_free()

func _on_KillZone_pressed():
	GlobalSoundEffects.sfx_play('coins')
	is_killed = true
	Tracker.set_boss_score()
	
	if selected_mob == 1:
		$AnimationPlayer.play("fade_out_1")
	else:
		$AnimationPlayer.play("fade_out_2")

func set_mob(mob_sp, mob_type):
	speed = mob_sp
	if mob_type == 1:
		$Spaniard.visible = true
	else:
		selected_mob = 2
		speed += 20
		$Spaniard.visible = false
		$Assassin.visible = true

func _on_AnimationPlayer_animation_finished(anim_name):
	queue_free()
