extends Node2D

func _ready():
	# Get the current stage name from the Global script
	var stage_name = LoadStage.get_current_stage()
	# Get the layers for the current stage
	var stage_layers = LoadStage.get_stage_layers(stage_name)
	
	if stage_layers.has("ground") and stage_layers.get("ground") != null:
		$ParallaxBackground/Layer1/ground.texture = load(stage_layers.get("ground"))
	else:
		print("Error: The Texture path is missing for stage: ", stage_name)
