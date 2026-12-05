extends Area2D


## Parameters
@export var speed: float = 200.0


func _physics_process(delta: float) -> void:
	position.y += delta * speed
