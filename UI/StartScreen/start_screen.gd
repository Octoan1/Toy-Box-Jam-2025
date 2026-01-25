extends Control

signal start_game

@onready var button_hover_sound: AudioStreamPlayer = $"../ButtonHoverSound"
@onready var button_select_sound: AudioStreamPlayer = $"../ButtonSelectSound"

func _ready() -> void:
	self.visible = true
	owner.visible = true

func _on_play_button_pressed() -> void:
	button_select_sound.play()
	start_game.emit()
	hide()


func _on_quit_button_pressed() -> void:
	button_select_sound.play()
	get_tree().quit()


func _on_info_button_pressed() -> void:
	button_select_sound.play()
	print("only nerds want info")


func _on_play_button_mouse_entered() -> void:
	button_hover_sound.play()

func _on_info_button_mouse_entered() -> void:
	button_hover_sound.play()

func _on_quit_button_mouse_entered() -> void:
	button_hover_sound.play()
