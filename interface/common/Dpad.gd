extends Node2D

# Define a custom signal
signal button_pressed(button_name)

func _on_Up_pressed():
	$down.visible = true
	emit_signal("button_pressed", "u")

func _on_Down_pressed():
	$down.visible = true
	emit_signal("button_pressed", "d")

func _on_Left_pressed():
	$down.visible = true
	emit_signal("button_pressed", "l")

func _on_Right_pressed():
	$down.visible = true
	emit_signal("button_pressed", "r")


func _on_Up_released():
	$down.visible = false
	emit_signal("button_pressed", "0")

func _on_Down_released():
	$down.visible = false
	emit_signal("button_pressed", "0")

func _on_Left_released():
	$down.visible = false
	emit_signal("button_pressed", "0")

func _on_Right_released():
	$down.visible = false
	emit_signal("button_pressed", "0")
