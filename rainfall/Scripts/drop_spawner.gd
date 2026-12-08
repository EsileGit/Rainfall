extends Marker2D
class_name DropSpawner

@onready var spawn_timer: Timer = $SpawnTimer


## A drop spawner is in charge of spawning Drops every x seconds
## Parameters
@export var scenes_to_spawn: Array[PackedScene]

## Signal 
signal on_drop_created(new_drop: Drop)


func _on_spawn_timer_timeout() -> void:
	if (scenes_to_spawn.is_empty()):
		print("Attention, t'as oublié de renseigner la data dans le spawner!!!")
		return
		
	spawn_one_drop(scenes_to_spawn.pick_random())
	pass # Replace with function body.

func spawn_one_drop(scene_to_spawn: PackedScene):
	var new_drop: Drop = scene_to_spawn.instantiate() as Drop
	if (not new_drop):
		print("Le type de scene n'est pas correct")
		return
	
	new_drop.speed = randf_range(200.0, 400.0)
	
	var screen: Rect2 = get_viewport_rect()
	
	# On ajoute la goutte dans la scène
	add_child(new_drop)
	
	var margin := new_drop.margin
	print("Drop of type %s has margin %d" % [new_drop.get_class(), margin])
	new_drop.global_position.x = randf_range(screen.position.x + margin, screen.end.x - margin)
	
	on_drop_created.emit(new_drop)

func start_spawning():
	spawn_timer.start()

func stop_timer():
	spawn_timer.stop()
	
func clear_drops():
	for child in get_children():
		if (child is Drop):
			child.queue_free()

func clear_and_stop():
	clear_drops()
	stop_timer()
