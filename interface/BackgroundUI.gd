extends ParallaxBackground

export(String, "Forest", "Mountain") var theme_name = "Forest"
export var sky = 0.2
export var darkcloud = 0.4
export var cloud = 0.6
export var tree = 0.8
export var ground = 0.1
export var stationary = false
export var enable_theme = false
export var layers = {"sky": true,"darkcloud": true,"cloud": true,"tree": true,"ground": true,}

var themes = {
	"Forest":
		{"sky" : "res://assets/image/Background Image/Parallax/sky.png", 
		"darkcloud": "res://assets/image/Background Image/Parallax/darkcloud.png", 
		"cloud": "res://assets/image/Background Image/Parallax/cloud.png", 
		"trees": "res://assets/image/Background Image/Parallax/trees.png", 
		"ground": "res://assets/image/Background Image/Parallax/ground.png"}, 
	"Mountain":
		{"sky" : "res://assets/image/Background Image/Parallax/mountain.png" , 
		"darkcloud": "res://assets/image/Background Image/Parallax/darkcloud.png", 
		"cloud": "res://assets/image/Background Image/Parallax/cloud.png", 
		"trees": "res://assets/image/Background Image/Parallax/solo_tree.png", 
		"ground": "res://assets/image/Background Image/Parallax/Blank.png"}, 
	}

func _ready():
	$sky.motion_scale = Vector2(sky,0)
	$darkcloud.motion_scale = Vector2(darkcloud,0)
	$cloud.motion_scale = Vector2(cloud,0)
	$tree.motion_scale = Vector2(tree,0)
	$ground.motion_scale = Vector2(ground,0)
	
	if enable_theme:
		
		var selected_theme = themes.get(theme_name)
		
		if layers.get("sky"):
			$sky/Sprite.texture = load(selected_theme.get("sky"))
		if layers.get("darkcloud"):
			$darkcloud/Sprite.texture = load(selected_theme.get("darkcloud"))
		if layers.get("cloud"):
			$cloud/Sprite.texture = load(selected_theme.get("cloud"))
		if layers.get("tree"):
			$tree/Sprite.texture = load(selected_theme.get("trees"))
		if layers.get("ground"):
			$ground/Sprite.texture = load(selected_theme.get("ground"))
			
	
	if stationary:
		$tree.motion_scale = Vector2(0,0)
		$ground.motion_scale = Vector2(0,0)
	
func _process(delta):
	scroll_base_offset -= Vector2(100,0)* delta
