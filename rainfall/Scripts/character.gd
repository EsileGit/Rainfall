extends Area2D
class_name Character

## Scene elements
@onready var sprite_2d: Sprite2D = $Sprite2D

## Parameters
@export var speed: float = 200.0
@export var margin: float = 180.0


## Signal
signal on_collision_entered(instanceID: int)


## Functions
func _ready() -> void:
	# Connection du signal qui détecte la collision avec "quelque chose"
	area_entered.connect(on_collision_with_something)
	

func on_collision_with_something(area: Area2D):
	# Quand on a collisionné, on émet un signal avec l'instance ID de ce avec quoi on a collisionné
	on_collision_entered.emit(area.get_instance_id())
	
func _physics_process(delta: float) -> void:
	# Le personnage bouge de droite et de gauche
	var direction: float = 0.0
	if (Input.is_action_pressed("ui_left")):
		direction += -1.0
	if (Input.is_action_pressed("ui_right")):
		direction += 1.0
		
	position.x += direction * speed * delta
	
	var screen: Rect2 = get_viewport_rect()
	
	# Le personnage ne peut pas sortir de l'écran
	position.x = clampf(position.x, screen.position.x + margin, screen.end.x - margin)
	
	# Le sprite s'oriente par rapport à sa direction
	if (not is_zero_approx(direction)):
		sprite_2d.flip_h = (direction < 0)
		
	
		
