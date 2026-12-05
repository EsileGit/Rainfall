extends Node

## Main game script


## Scene elements
@onready var hud: HUD = %HUD
@onready var character: Character = %Character




func _ready() -> void:
	for child in get_children():
		if (child is Drop):
			child.add_drop_points.connect(add_points)
			character.on_collision_entered.connect(child.on_being_catched)
	
	
	
	
func add_points(points_to_add: int):
	print("Je dois ajouter %d points" %points_to_add)
	
