extends Control

@onready var score_popup = $Background/ScorePopup
@onready var score_list = $Background/ScorePopup/ScrollContainer/VBoxContainer

# Buttons

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://game.tscn")

func _on_scores_pressed() -> void:
	score_popup.visible = true

func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_close_pressed():
	score_popup.visible = false
