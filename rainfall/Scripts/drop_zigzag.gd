extends Drop

@onready var sprite_2d: Sprite2D = $Sprite2D

## Parameters
@export_range(0.0, 90.0, 0.5, "degrees") var zigzag_max_angle: float = 25.0 
@export var zigzag_duration: float = 0.8 # Seconds


## Runtime
var zigzag_max_angle_rad: float
var total_elapsed_time: float = 0.0
var fall_direction: Vector2 = Vector2.DOWN
var cycle_length: float = TAU
var random_phase_shift: float	# Allows to have drops that don't always synchronize (without this, all drops "zig zag" together)

func _ready():
	zigzag_max_angle_rad = deg_to_rad(zigzag_max_angle)
	if (zigzag_duration > 0):
		cycle_length = TAU / zigzag_duration
	random_phase_shift = randf_range(0, TAU)
	
	update_fall_direction()
	
func move_drop(delta: float) -> void:
	# We compute the "rotation" from the total elapsed time
	total_elapsed_time += delta
	update_fall_direction()
	global_position += speed * delta * fall_direction

func update_fall_direction() -> void:
	# Complicated maths to say that we oscillate between zigzag_max_angle_rad downwards...
	var angle: float = zigzag_max_angle_rad * sin(cycle_length * total_elapsed_time + random_phase_shift)
	fall_direction = Vector2.DOWN.rotated(angle)
	
	# Sprite rotation for beautifulness...
	sprite_2d.rotation = angle
