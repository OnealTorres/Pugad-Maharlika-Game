extends ParallaxBackground

func _ready():
	$sky/Sprite.texture = load("res://assets/image/Background Image/Clouds/Clouds 1/1.png")
	$darkcloud/Sprite.texture = load("res://assets/image/Background Image/Clouds/Clouds 1/2.png")
	$cloud/Sprite.texture = load("res://assets/image/Background Image/Clouds/Clouds 5/5.png")
	
func _process(delta):
	scroll_base_offset -= Vector2(100,0)* delta
