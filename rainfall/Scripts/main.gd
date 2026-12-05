extends Node

## Main game script

## Scene elements
@onready var hud: HUD = %HUD
@onready var character: Character = %Character


## Functions
func _ready() -> void:
	# On parcourt tous les enfants de la scène pour connecter les signaux 
	# vers et depuis les gouttes
	for child in get_children():
		if (child is Drop):
			child.add_drop_points.connect(add_points)
			character.on_collision_entered.connect(child.on_being_catched)
	
	
	
	
func add_points(points_to_add: int):
	# Le HUD devra se mettre à jour
	print("Je dois ajouter %d points" %points_to_add)
	
