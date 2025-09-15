extends Control

onready var login_scene = preload("res://interface/Login.tscn")
onready var createacc_scene = preload("res://interface/CreateAccount.tscn")
var login_instance = null
var create_account_instance = null


func _ready():
	Engine.time_scale = 1
	login_instance = login_scene.instance()
	create_account_instance = createacc_scene.instance()
	
	
	add_child(login_instance)
	add_child(create_account_instance)
	
	
	
	# Show only the login screen first
	login_instance.show()
	create_account_instance.hide()


func _show_create_account():
	login_instance.hide()
	create_account_instance.show()

func _show_login():
	create_account_instance.hide()
	login_instance.show()

	
#func _proceed_to_main_menu():
#    # Hide verification scene and show the main menu or logged-in screen
#    verification_instance.hide()
#    # Assuming the main menu is already loaded or will be shown after verification
#    # You can also change scenes if needed:
#    get_tree().change_scene("res://interface/MainMenu.tscn")
