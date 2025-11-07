extends Control

func _ready():
	$VBoxContainer/StartGameButton.grab_focus()

func _on_StartGameButton_pressed():
	get_tree().change_scene("res://scenes/World.tscn")


func _on_QuitGameButton_pressed():
	get_tree().quit()
