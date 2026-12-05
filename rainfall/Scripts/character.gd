extends Area2D
class_name Character

## Scene elements
@onready var sprite_2d: Sprite2D = $Sprite2D

## Parameters
@export var speed: float = 200.0
@export var margin: float = 180.0


## Signal
signal on_collision_entered(instanceID: int)

func _ready() -> void:
	area_entered.connect(on_collision_with_something)
	

func on_collision_with_something(area: Area2D):
	print("Je collide avec ", area)
	on_collision_entered.emit(area.get_instance_id())
	
func _physics_process(delta: float) -> void:
	
	var direction: float = 0.0
	if (Input.is_action_pressed("ui_left")):
		direction += -1.0
	if (Input.is_action_pressed("ui_right")):
		direction += 1.0
		
	position.x += direction * speed * delta
	
	var screen: Rect2 = get_viewport_rect()
	
	position.x = clampf(position.x, screen.position.x + margin, screen.end.x - margin)
	
	if (not is_zero_approx(direction)):
		sprite_2d.flip_h = (direction < 0)
		
	
		
