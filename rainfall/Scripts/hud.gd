extends CanvasLayer
class_name HUD

## Scene elements
@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart


## Functions

func update_score(new_score: int):
	label_score.text = "Score: %d" %new_score
