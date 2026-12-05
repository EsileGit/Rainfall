extends Area2D
class_name Character

## Scene elements
@onready var sprite_2d: Sprite2D = $Sprite2D

## Parameters
@export var speed: float = 200.0




func _ready() -> void:
	print("speed ", speed)

func _physics_process(delta: float) -> void:
	
	var direction: float = 0.0
	if (Input.is_action_pressed("ui_left")):
		direction += -1.0
	if (Input.is_action_pressed("ui_right")):
		direction += 1.0
		
	position.x += direction * speed * delta
	
	if (!is_zero_approx(direction)):
		sprite_2d.flip_h = (direction < 0)
	
		
