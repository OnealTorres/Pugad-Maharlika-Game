extends Control

var texture_rects = []
var active_texture_rect = null


	
# Called when the node enters the scene tree for the first time.
func _ready():
	GlobalSoundEffects.sfx_play("selectthearena")
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage1/img_select_stage1)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage2/img_select_stage2)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage3/img_select_stage3)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage4/img_select_stage4)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage5/img_select_stage5)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage6/img_select_stage6)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage7/img_select_stage7)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage8/img_select_stage8)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage9/img_select_stage9)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage10/img_select_stage10)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage11/img_select_stage11)
	texture_rects.append($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage12/img_select_stager)

	# Connect signals to button presses
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage1.connect("pressed", self, "_on_btnstage1_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage2.connect("pressed", self, "_on_btnstage2_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage3.connect("pressed", self, "_on_btnstage3_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage4.connect("pressed", self, "_on_btnstage4_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage5.connect("pressed", self, "_on_btnstage5_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage6.connect("pressed", self, "_on_btnstage6_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage7.connect("pressed", self, "_on_btnstage7_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage8.connect("pressed", self, "_on_btnstage8_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage9.connect("pressed", self, "_on_btnstage9_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage10.connect("pressed", self, "_on_btnstage10_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage11.connect("pressed", self, "_on_btnstage11_pressed")
	$NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage12.connect("pressed", self, "_on_btnstage12_pressed")
	
func _on_btnback_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Arcade.tscn")

func _on_btnstage1_pressed():
	LoadStage.set_current_stage("stage1")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Silang's House"
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://assets/image/Background Image/Stage BG/Houses/Gabriela house/Gabrielas House .png")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage1/img_select_stage1)

func _on_btnstage2_pressed():
	LoadStage.set_current_stage("stage2")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Forest"	
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/Stage2bg.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage2/img_select_stage2)

func _on_btnstage3_pressed():
	LoadStage.set_current_stage("stage3")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Vigan City"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/vigan.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage3/img_select_stage3)

func _on_btnstage4_pressed():
	LoadStage.set_current_stage("stage4")	
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "The Camp"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/silang_camp.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage4/img_select_stage4)

func _on_btnstage5_pressed():
	LoadStage.set_current_stage("stage5")	
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Bantay Church"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/bantay_church.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage5/img_select_stage5)

func _on_btnstage6_pressed():
	LoadStage.set_current_stage("stage6")	
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Town of Bantay"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/bantay_town.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage6/img_select_stage6)

func _on_btnstage7_pressed():
	LoadStage.set_current_stage("stage7")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Loag Beach"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/loag_beach.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage7/img_select_stage7)


func _on_btnstage8_pressed():
	LoadStage.set_current_stage("stage8")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "River"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/abra_river.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage7/img_select_stage8)

func _on_btnstage9_pressed():
	LoadStage.set_current_stage("stage9")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Tingguian Mountains"	
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/mountains.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage9/img_select_stage9)

func _on_btnstage10_pressed():
	LoadStage.set_current_stage("stage10")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Rice Fields"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://tilemap/rice_fields.tres")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage10/img_select_stage10)

func _on_btnstage11_pressed():
	LoadStage.set_current_stage("stage11")
	$NinePatchRect/HBoxContainer2/Control/VBoxContainer/place_names.text = "Town of Santa"		
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://assets/image/Background Image/Stage BG/Houses/Town of Santa/Santa .png")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage11/img_select_stage11)

func _on_btnstage12_pressed():
	var scroll_container = $NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer
	LoadStage.set_current_stage(scroll_container.get_random_stage())	
	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://assets/image/Background Image/Hills/nature_1/origbig.png")
	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnstage12/img_select_stager)
	
#func _on_btnrandom_stage_pressed():
#	LoadStage.set_current_stage("")	
#	$NinePatchRect/HBoxContainer2/Control/img_stage_background.texture = ResourceLoader.load("res://assets/image/Background Image/Hills/nature_1/origbig.png")
#	show_texture_rect($NinePatchRect/HBoxContainer/NinePatchRect/ScrollContainer/MarginContainer/HBoxContainer/btnrandom_stage/img_select_stager)

func show_texture_rect(selected_texture_rect):
	GlobalSoundEffects.sfx_play('click')
	if active_texture_rect != null:
		active_texture_rect.visible = false

	if selected_texture_rect != null:
		selected_texture_rect.visible = true
		active_texture_rect = selected_texture_rect
		
# Change scene
func _on_btn_next_scene_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://scenes/fighting stage/fight stage.tscn")


