extends CanvasLayer
class_name HUD

## Scene elements
@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart
@onready var game_over_audio: AudioStreamPlayer = $GameOverAudio
@onready var panel_credits: Panel = %PanelCredits
@onready var button_credits: Button = %ButtonCredits

signal request_start_game

## Functions
func _ready() -> void:
	button_start.pressed.connect(on_start_button_pressed)
	
func update_score(new_score: int):
	label_score.text = "Score: %d" %new_score
	
func update_life(new_life: int, max_lives: int = 3):
	label_lives.text = "Lives: %d/%d" %[new_life, max_lives]
	
func on_start_button_pressed():
	button_start.visible = false
	request_start_game.emit()
	hide_credits()

func on_game_over():
	button_start.text = "Restart"
	button_start.visible = true
	button_credits.visible = true
	game_over_audio.play()


func update_display_from_game_difficulty(difficulty: GameTypes.GameDifficulty):
	label_lives.visible = difficulty == GameTypes.GameDifficulty.Life


func _on_button_credits_pressed() -> void:
	panel_credits.visible = !panel_credits.visible

func hide_credits():
	panel_credits.visible = false
	button_credits.visible = false
