extends Control

export (String, "exclamation", "question", "letter") var type = null
var selected_type = { "exclamation":"res://assets/image/character/roam/exclamation.png", "question":"res://assets/image/character/roam/question.png", "letter": "res://assets/image/character/roam/letter.png"}

func _ready():
	if type:
		$Sprite.texture = load(selected_type[type])
		
func set_type(notice_type):
	$Sprite.texture = load(selected_type[notice_type])

func destroy_notice():
	queue_free()
