extends Marker2D
class_name DropSpawner

## A drop spawner is in charge of spawning Drops every x seconds
@export var scene_to_spawn: PackedScene

# Où doit-on ajouter la goute ?
# La goutte qu'on créé dynamiquement est-elle fonctionnelle toute seule ?

func _on_spawn_timer_timeout() -> void:
	spawn_one_drop()
	pass # Replace with function body.

func spawn_one_drop():
	scene_to_spawn.instantiate()
	pass
