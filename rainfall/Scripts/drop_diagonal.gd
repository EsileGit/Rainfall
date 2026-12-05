extends Drop
@onready var sprite_2d: Sprite2D = $Sprite2D


@export_range(0.0, 45.0, 0.5, "degrees") var spread_angle: float = 10.0 # degrees

## Runtime
var fall_direction: Vector2 

func _ready():
	set_random_diagonal_direction()
	
func set_random_diagonal_direction():
	var half_spread: float = deg_to_rad(spread_angle) / 2.0
	fall_direction = Vector2.DOWN.rotated(randf_range(-half_spread, half_spread))
	sprite_2d.rotation = Vector2.DOWN.angle_to(fall_direction)
	
func move_drop(delta: float):
	global_position += speed * delta * fall_direction
