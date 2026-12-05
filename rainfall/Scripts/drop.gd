extends Area2D
class_name Drop

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

## Parameters
@export var speed: float = 200.0
@export var score: int = 10

signal add_drop_points(score: int)
	
func _physics_process(delta: float) -> void:
	position.y += delta * speed
	
func on_being_catched(instanceID: int):
	print("Est-ce moi qui suis attrapée ?")
	if (get_instance_id() != instanceID):
		return
	print("C'est bien moi")
		
	audio_stream_player_2d.play()
	add_drop_points.emit(score)
	
	set_physics_process(false)
	visible = false

	await audio_stream_player_2d.finished
	
	queue_free()
