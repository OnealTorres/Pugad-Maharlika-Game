extends Control

# LineEdit nodes for email and password input
onready var email_input = $NinePatchRect/NinePatchRect2/txtemail
onready var password_input = $NinePatchRect/NinePatchRect2/txtpassword
var is_pressed = false

var file_path = "user://json/Settings.txt"
var presets = null

func _ready():
	
	var file = File.new()  # Create a new File object
	if file.file_exists(file_path):  # Check if the file exists
		if file.open(file_path, File.READ) == OK:  # Open the file in read mode
			var file_content = JSON.parse(file.get_as_text()) # Read the entire content
			file.close()  # Close the file after reading
			
			if file_content.error == OK:
				var result = file_content.result
				presets = result

# Create Account Button: shows the CreateAccount section and hides the parent section
func _on_btncreateaccount_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/CreateAccount.tscn")

# Login Button
func _on_btnlogin_pressed():
	GlobalSoundEffects.sfx_play('click')
	if not is_pressed:
	
		# Get email and password from user input
		var email = email_input.text.strip_edges() # Remove leading/trailing spaces
		var password = password_input.text.strip_edges()

		# Check if inputs are empty
		if email == "" or password == "":
			$Toast.show_toast("Please fill in both email and password fields.")
			
		else:
			add_child(load("res://interface/Loading.tscn").instance())
			is_pressed = true
			$NinePatchRect/NinePatchRect2/btnlogin.disabled = true
			# If inputs are valid, proceed with login request
			API.handle_init_post_request(true, "/auth/login", {"email": email, "password": password, "deviceId": presets.deviceId})
			$Toast.show_toast("Attempting to login...")
			
# Forgot Password Button
func _on_btnforgotpassword_pressed():
	GlobalSoundEffects.sfx_play('click')
	OS.shell_open(API.appURL)
	

func _process(delta):
	if(API.has_payload()):#checks if there is a payload after a request
		
		var result = API.get_payload()
		if result.errors != []:
				if has_node("Loading"):
					get_node("Loading").queue_free()
				
				$Toast.show_toast(result.errors[0].msg)
				is_pressed = false
				$NinePatchRect/NinePatchRect2/btnlogin.disabled = false
		
		
		if result.has("account"):
		# Destructure the code 
			if result.errors != []:
				if has_node("Loading"):
					get_node("Loading").queue_free()
				
				$Toast.show_toast(result.errors[0].msg)
				is_pressed = false
				$NinePatchRect/NinePatchRect2/btnlogin.disabled = false
				
			else:
				DataStorage.set_jwt_token(result.token)
				DataStorage.set_refresh_token(result.refreshToken)
				DataStorage.set_account(result.account)
				Tracker.set_progress(result.account.progress)
				DataStorage.set_role(result.account.role)
				
				if result.account.profile:
					
					API.handle_image_get_request(true, result.account.profile)
				
				get_tree().change_scene("res://interface/Menu.tscn")
