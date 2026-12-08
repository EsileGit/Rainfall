extends Area2D
class_name Drop

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

## Parameters
@export var speed: float = 200.0
@export var score: int = 10
@export var margin: float = 30.0

## Signal
signal add_drop_points(score: int)
	
## Functions
func _physics_process(delta: float) -> void:
	move_drop(delta)


func on_being_catched(instanceID: int):
	# On vérifie si la goutte qui est à l'origine de la collision est bien NOUS
	if (get_instance_id() != instanceID):
		return
		
	# Oui c'est bien nous, on peut réagir.		
	audio_stream_player_2d.play()
	add_drop_points.emit(score)
	
	set_physics_process(false)
	visible = false

	# On attend que le AudioStreamPlayer ait fini de jouer son son (...)
	await audio_stream_player_2d.finished
	
	queue_free()
	
func move_drop(delta: float):
	position.y += delta * speed
