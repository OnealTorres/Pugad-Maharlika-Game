extends ScrollContainer

export(float, 0.5, 1, 0.1) var card_scale = 1
export(float, 1, 1.5, 0.1) var card_current_scale = 1.3
export(float, 0.1, 1, 0.1) var scroll_duration = 1.2

var card_current_index: int = 0
var card_x_positions: Array = []
var previous_card_index: int = -1  # To track the previously centered card

onready var scroll_tween: Tween = Tween.new()
onready var margin_r: int = $MarginContainer.get("custom_constants/margin_right")
onready var card_space: int = $MarginContainer/HBoxContainer.get("custom_constants/separation")
onready var card_nodes: Array = $MarginContainer/HBoxContainer.get_children()

onready var buttons = [
	$MarginContainer/HBoxContainer/btnstage1,
	$MarginContainer/HBoxContainer/btnstage2,
	$MarginContainer/HBoxContainer/btnstage3,
	$MarginContainer/HBoxContainer/btnstage4,
	$MarginContainer/HBoxContainer/btnstage5,
	$MarginContainer/HBoxContainer/btnstage6,
	$MarginContainer/HBoxContainer/btnstage7,
	$MarginContainer/HBoxContainer/btnstage8,
	$MarginContainer/HBoxContainer/btnstage9,
	$MarginContainer/HBoxContainer/btnstage10,
	$MarginContainer/HBoxContainer/btnstage11,
	$MarginContainer/HBoxContainer/btnstage12
]
 
var israndom = false
var random_stage = ""
# For Random Stage Picker
var stages = [
	"stage1", "stage2", "stage3" , "stage4", "stage5", "stage6", "stage7", "stage8", "stage9", "stage10", "stage11"
]


func _ready() -> void:
	randomize()
	add_child(scroll_tween)
	yield(get_tree(), "idle_frame")
	
	get_h_scrollbar().modulate.a = 0

	for _card in card_nodes:
		var _card_pos_x: float = (margin_r + _card.rect_position.x) - ((rect_size.x - _card.rect_size.x) / 2)
		_card.rect_pivot_offset = (_card.rect_size / 2)
		card_x_positions.append(_card_pos_x)

	scroll_horizontal = card_x_positions[card_current_index]
	scroll()

	# Connect each button to the scrolling function
	for i in range(buttons.size()):
		buttons[i].connect('pressed', self, "_on_button_pressed", [i])

func _process(delta: float) -> void:
	for _index in range(card_x_positions.size()):
		var _card_pos_x: float = card_x_positions[_index]
		var _swipe_length: float = (card_nodes[_index].rect_size.x / 2) + (card_space / 2)
		var _swipe_current_length: float = abs(_card_pos_x - scroll_horizontal)
		var _card_scale: float = range_lerp(_swipe_current_length, _swipe_length, 0, card_scale, card_current_scale)
		var _card_opacity: float = range_lerp(_swipe_current_length, _swipe_length, 0, 0.3, 1)

		_card_scale = clamp(_card_scale, card_scale, card_current_scale)
		_card_opacity = clamp(_card_opacity, 0.3, 1)

		card_nodes[_index].rect_scale = Vector2(_card_scale, _card_scale)
		card_nodes[_index].modulate.a = _card_opacity

		if _swipe_current_length < _swipe_length:
			card_current_index = _index

	# If the card index has changed (a new card is centered)
	if card_current_index != previous_card_index:
		previous_card_index = card_current_index
		buttons[card_current_index].emit_signal("pressed")  # Trigger the pressed signal for the centered card's button

func scroll() -> void:
	scroll_tween.interpolate_property(
		self,
		"scroll_horizontal",
		scroll_horizontal,
		card_x_positions[card_current_index],
		scroll_duration,
		Tween.TRANS_QUAD,
		Tween.EASE_OUT
	)

	for _index in range(card_nodes.size()):
		var _card_scale: float = card_current_scale if _index == card_current_index else card_scale
		scroll_tween.interpolate_property(
			card_nodes[_index],
			"rect_scale",
			card_nodes[_index].rect_scale,
			Vector2(_card_scale, _card_scale),
			scroll_duration,
			Tween.TRANS_BACK,
			Tween.EASE_OUT
		)
	scroll_tween.start()

func _on_ScrollContainer_gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			scroll_tween.stop_all()
		else:
			scroll()

func _on_button_pressed(button_index: int) -> void:
	# Update the current card index based on the button clicked
	card_current_index = button_index
	if button_index == 11:
		var index = randi() % 11
		israndom = true 
		random_stage = stages[index]
		
	else:
		israndom = false
		
	scroll()
	

func get_random_stage():
	return random_stage
