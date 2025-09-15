extends Control

onready var code_input = $NinePatchRect/NinePatchRect/txtcode
onready var submit_button = $NinePatchRect/NinePatchRect/btnverify
onready var message_label = $NinePatchRect/ErrorMessage/NinePatchRect/NinePatchRect/lblerrormsg

# This function is called when the scene is ready
func _ready():
	# Initialize message label as hidden
	pass

# Called when the submit button is pressed
func _on_submit_button_pressed():
	var entered_code = code_input.text.strip_edges()

	if entered_code == "":
		$Toast.show_toast("Please enter the verification code.")		
		return

	# Call a function to validate the code
	_verify_code(entered_code)

# Function to verify the entered code
func _verify_code(code):
	# Here you would typically call an API or check if the code is valid
	# For this example, let's assume the correct code is "123456"

	if code == "123456": # Example of a correct verification code
		_on_verification_success()
	else:
		$Toast.show_toast("Invalid verification code. Please try again.")				

# Function to handle successful verification
func _on_verification_success():
	$Toast.show_toast("Account verified successfully!", true)
	# Hide the verification scene or proceed to the next scene (like the main menu)
	get_parent()._proceed_to_main_menu()

# Function to show messages on the screen

