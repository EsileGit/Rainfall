extends Node

## Main game script

## Scene elements
@onready var hud: HUD = %HUD
@onready var character: Character = %Character

## Runtime
var score:int = 0:
	set(value):
		score = value
		points_updated.emit(score)
	
## Signal
signal points_updated(new_points)


## Functions
func _ready() -> void:
	# On parcourt tous les enfants de la scène pour connecter les signaux 
	# vers et depuis les gouttes
	for child in get_children():
		if (child is Drop):
			child.add_drop_points.connect(add_points)
			character.on_collision_entered.connect(child.on_being_catched)
	
	# Mettre à jour le HUD
	update_hud()
	
	# Connecter le HUD au signal
	points_updated.connect(hud.update_score)
	
func add_points(points_to_add: int):
	# Le HUD devra se mettre à jour
	score += points_to_add
	
func update_hud():
	hud.update_score(score)
