extends Node2D

func _ready():
	# Load and display the current stage
	load_current_stage()

# Function to load and display the current stage
func load_current_stage():
	# Clear any existing children to avoid duplicate nodes
	for child in get_children():
		child.queue_free()

	# Get the current stage name from the Global script
	var stage_name = LoadStage.get_current_stage()
	# Get the layers for the current stage
	var stage_layers = LoadStage.get_stage_layers(stage_name)
	
	# Iterate through the layers and create TextureRect nodes for each layer
	for layer_name in stage_layers.keys():
		var texture_path = stage_layers[layer_name]
		var texture = load(texture_path)
		if texture:
			# Create a new TextureRect
			var texture_rect = Sprite.new()
			texture_rect.texture = texture
		#	texture_rect.expand = true
		#	texture_rect.stretch_mode = Sprite.STRETCH_SCALE_ON_EXPAND
			# Optionally set position, size, or other properties
			#texture_rect.rect_min_size = Vector2(1600, 820) # Example size
			texture_rect.position = Vector2(800, 360)
			add_child(texture_rect)
		else:
			print("Failed to load texture for layer: ", layer_name)

# Example function for a button press to change stages
func _on_btnstage1_pressed():
	LoadStage.set_current_stage("stage1")
	load_current_stage()

func _on_btnstage2_pressed():
	LoadStage.set_current_stage("stage2")
	load_current_stage()
