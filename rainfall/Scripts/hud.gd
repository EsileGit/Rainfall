extends CanvasLayer
class_name HUD

## Scene elements
@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart

signal request_start_game

## Functions
func _ready() -> void:
	button_start.pressed.connect(on_start_button_pressed)
	
	
func update_score(new_score: int):
	label_score.text = "Score: %d" %new_score
	
func on_start_button_pressed():
	button_start.visible = false
	request_start_game.emit()
