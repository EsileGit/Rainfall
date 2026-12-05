extends Marker2D
class_name DropSpawner

@onready var spawn_timer: Timer = $SpawnTimer


## A drop spawner is in charge of spawning Drops every x seconds
## Parameters
@export var scene_to_spawn: PackedScene
@export var margin_drop: float = 30.0

## Signal 
signal on_drop_created(new_drop: Drop)


func _on_spawn_timer_timeout() -> void:
	spawn_one_drop()
	pass # Replace with function body.

func spawn_one_drop():
	var new_drop: Node2D = scene_to_spawn.instantiate()
	
	var screen: Rect2 = get_viewport_rect()
	
	# On ajoute la goutte dans la scène
	add_child(new_drop)
	
	new_drop.global_position.x = randf_range(screen.position.x + margin_drop, screen.end.x - margin_drop)
	
	on_drop_created.emit(new_drop)

func start_spawning():
	spawn_timer.start()
