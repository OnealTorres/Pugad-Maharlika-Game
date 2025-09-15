extends Area2D

var velocity = Vector2.ZERO  # Set when the projectile is instanced
var speed = 500  # Default speed
var lifespan = 0.1  # Lifespan before projectile gets destroyed
var attack_type = ""  # Default attack type
var status_effect = "none"  # Default status effect
var attacker = ""  # Set this based on your logic
var projectile_damage = 0  # This will be set when the projectile is instantiated
var is_destroyed = false  # Track if the projectile has been destroyed

func _ready():
	connect("body_entered", self, "_on_body_entered")  # Connect signal for collision detection
	$small.disabled = true
	$medium.disabled = true
	$large.disabled = true
	$tiny.disabled = true
	$explode.disabled = true
	$blast.disabled = true
	$straight.disabled = true
	$flat.disabled = true
	$bullet.disabled = true
	$bulletchance.disabled = true
	$arrow.disabled = true
	# Enable the appropriate CollisionShape2D based on attack_type
	if attack_type == "small":
		$small.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "medium":
		$medium.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "large":	
		$large.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "tiny":
		$tiny.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
#		lifespan = 0.3  # Set lifespan for tiny projectile
#		speed = 8000  # Set speed for tiny projectile
	elif attack_type == "tinychance":
		$tiny.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
		# For Chances
		var percentage_chance = 0.4  # Percentage to loss
		# Roll a number between 0 and 1 every time the condition is checked
		if randf() > percentage_chance:
			queue_free()  # Remove the projectile after its lifespan
#		lifespan = 0.3  # Set lifespan for tiny projectile
#		speed = 8000  # Set speed for tiny projectile
	elif attack_type == "explode":
		$explode.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "blast":
		$blast.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "straight":
		$straight.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "flat":
		$flat.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		$bullet_.visible = false
		$bullettrails.visible = false
	elif attack_type == "bullet":
		$bullet.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
	elif attack_type == "bulletchance":
		$bulletchance.disabled = false
		$arrowtrails.visible = false
		$arrow_.visible = false
		# For Chances
		var percentage_chance = 0.4  # Percentage to loss
		# Roll a number between 0 and 1 every time the condition is checked
		if randf() > percentage_chance:
			queue_free()  # Remove the projectile after its lifespan
#		lifespan = 0.3  # Set lifespan for tiny projectile
#		speed = 8000  # Set speed for tiny projectile
	elif attack_type == "arrow":
		$arrow.disabled = false
		$bullet_.visible = false
		$bullettrails.visible = false
		
	# Yield for the projectile's lifespan
	yield(get_tree().create_timer(lifespan), "timeout")

	# Ensure the projectile hasn't already been destroyed (e.g., by collision)
	if not is_destroyed:
		queue_free()  # Remove the projectile after its lifespan

func _physics_process(delta):
	# Move the projectile using its velocity and speed
	position += velocity * speed * delta

func _on_body_entered(body):
	# Ensure this function doesn't trigger after the projectile is destroyed
	if is_destroyed:
		return
	# Assuming the attacker's group is set when instancing the projectile (attacker can be "player" or "player2")
	if attacker == "player":
		if body.is_in_group("player2"):
			if body.has_method("apply_damage"):
				# Determine the direction of the attack based on the velocity
				var attack_direction = ""
				if velocity.x > 0:
					attack_direction = "right"
				else:
					attack_direction = "left"
				
				# Apply damage
				body.apply_damage(projectile_damage, attack_direction, status_effect)
				
				# Apply status effect if any
				if body.has_method("apply_status_effect") and status_effect != "none":
					body.apply_status_effect(status_effect)  # Apply the corresponding status effect
				GlobalFighterSelection.hitsuccess = "player2"
				is_destroyed = true  # Mark the projectile as destroyed
				queue_free()  # Destroy the projectile after hitting something

	elif attacker == "player2":
		if body.is_in_group("player"):
			if body.has_method("apply_damage"):
				# Determine the direction of the attack based on the velocity
				var attack_direction = ""
				if velocity.x > 0:
					attack_direction = "right"
				else:
					attack_direction = "left"
				
				# Apply damage
				body.apply_damage(projectile_damage, attack_direction, status_effect)
				
				# Apply status effect if any
				if body.has_method("apply_status_effect") and status_effect != "none":
					body.apply_status_effect(status_effect)  # Apply the corresponding status effect
				GlobalFighterSelection.hitsuccess = "player"
				is_destroyed = true  # Mark the projectile as destroyed
				queue_free()  # Destroy the projectile after hitting something
