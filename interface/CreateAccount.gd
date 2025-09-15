extends Control

# LineEdit nodes for user input
onready var email_input = $NinePatchRect/NinePatchRect/txtemail
onready var username_input = $NinePatchRect/NinePatchRect/txtusername
onready var password_input = $NinePatchRect/NinePatchRect/txtpassword
onready var confirm_password_input = $NinePatchRect/NinePatchRect/txtconfirmpassword

var user_email = ""
var user_username = ""

func _ready():
	# Initialize UI or prepare any necessary data
	pass

# Button to create an account
func _on_btncreateaccount_pressed():
	GlobalSoundEffects.sfx_play('click')
	
	# Retrieve user input
	var email = email_input.text.strip_edges()
	var username = username_input.text.strip_edges()
	var password = password_input.text.strip_edges()
	var confirm_password = confirm_password_input.text.strip_edges()
	
	# Check for empty fields
	if email == "" or username == "" or password == "" or confirm_password == "":
		$Toast.show_toast("All fields must be filled!")
	# Check if passwords match
	elif password != confirm_password:
		$Toast.show_toast("Passwords do not match!")
	else:	
		add_child(load("res://interface/Loading.tscn").instance())
		user_email = email
		user_username = username
		API.handle_init_post_request(true, "/auth/register", {"username": username , "email": email , "password": password})
		
func _process(delta):
	if(API.has_payload()):#checks if there is a payload after a request
		var result = API.get_payload()
		# Destructure the code 
		if result.errors != []:
			if has_node("Loading"):
				get_node("Loading").queue_free()
			$Toast.show_toast(result.errors[0].msg)
			
		else:
			if has_node("Loading"):
				get_node("Loading").queue_free()
			DataStorage.set_player_id(result.id)
			
			API.handle_post_request(false, "https://api.emailjs.com/api/v1.0/email/send", 
			{
				"service_id": "service_fp4kl58",
				"template_id": "template_2rt35su",
				"user_id": "7ZnP8XVakorqeHNIy",
				"accessToken":"2TUUCIF-5lM22MCX8fdhx",
				"template_params": {
					"username": user_username,
					"siteURL": API.serverURL,
					"id": DataStorage.get_player_id(),
					"recipient": user_email
				}
			}, true, false)
			
			$Toast.show_toast("Success! Please check your email.")
			#$Verify.visible = true
			

func _on_btnlogin_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Login.tscn")


func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	get_tree().change_scene("res://interface/Login.tscn")
	
