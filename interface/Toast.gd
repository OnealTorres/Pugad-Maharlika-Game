extends Control

# Set a reference to the Label node
onready var toast_label = $ToastContainer/lblerror  # Path to the Label node
onready var tween = $Tween  # Path to the Tween node
onready var toast_container = $ToastContainer

# Function to show the toast message
func show_toast(message: String, duration: float = 2.0):
	if tween.is_active():
		tween.stop_all()  # Stop any active tweens to reset animation
	
	toast_label.text = message
	toast_container.show()

	# Start fade-in and fade-out animations
	tween.interpolate_property(toast_container, "modulate", Color(1, 1, 1, 0), Color(1, 1, 1, 1), 0.5, Tween.TRANS_LINEAR, Tween.EASE_IN_OUT)
	tween.interpolate_property(toast_container, "modulate", Color(1, 1, 1, 1), Color(1, 1, 1, 0), 0.5, Tween.TRANS_LINEAR, Tween.EASE_IN_OUT, duration)

	# Start the tween animation
	tween.start()

# Optionally, a signal to hide the toast once the animation completes
func _on_Tween_tween_completed(object, key):
	toast_container.hide()
