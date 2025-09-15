extends Control
var page = 1
var pages = [
	"res://assets/image/tutorial/dpad.png",
	"res://assets/image/tutorial/inspect.png",
	"res://assets/image/tutorial/sprint.png",
	"res://assets/image/tutorial/quest button.png",
	"res://assets/image/tutorial/map button.png",
	"res://assets/image/tutorial/settings.png",
	"res://assets/image/tutorial/quest giver.png",
	"res://assets/image/tutorial/interactive and enemies.png",
	"res://assets/image/tutorial/dpad.jpg",
	"res://assets/image/tutorial/block.jpg",
	"res://assets/image/tutorial/skill1.jpg",
	"res://assets/image/tutorial/skill2.jpg",
	"res://assets/image/tutorial/attack.jpg",
	"res://assets/image/tutorial/quizandboss.jpg",
	]
	
var max_page = len(pages)

	
var file_path = "user://json/Settings.txt"
var presets = null

func _ready():
	$NinePatchRect/lblpage.text = "1/"+ str(max_page)
	
	var file = File.new()  # Create a new File object
	if file.file_exists(file_path):  # Check if the file exists
		if file.open(file_path, File.READ) == OK:  # Open the file in read mode
			var file_content = JSON.parse(file.get_as_text()) # Read the entire content
			file.close()  # Close the file after reading

			if file_content.error == OK:
				var result = file_content.result
				presets =  result
				
				if result.tutorial:
					get_tree().change_scene("res://interface/Introduction.tscn")

func write_text_file(text):
	text = JSON.print(text)
	var file = File.new()  # Create a new File object
	if file.open(file_path, File.WRITE) == OK:  # Open the file in write mode
		file.store_string(text)  # Write the text into the file
		file.close()  # Close the file after writing

func _set_tutorial_taken():
	presets.tutorial = true
	write_text_file(presets)

func _on_btnnext_pressed():
	GlobalSoundEffects.sfx_play('click')
	if page <= max_page-1:
		page += 1
		$NinePatchRect/lblpage.text =str(page) + "/" + str(max_page)
		$NinePatchRect/TutorialPage.texture = load(pages[page-1])
		
		if page == max_page:
			$NinePatchRect/btnclose.visible = true
			_set_tutorial_taken()

func _on_btnback_pressed():
	GlobalSoundEffects.sfx_play('click')
	if page-1 >= 1:
		page -= 1
		$NinePatchRect/lblpage.text =str(page) + "/" + str(max_page)
		$NinePatchRect/TutorialPage.texture = load(pages[page-1])
		
		if page != max_page:
			$NinePatchRect/btnclose.visible = false
			
			
func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Introduction.tscn")
