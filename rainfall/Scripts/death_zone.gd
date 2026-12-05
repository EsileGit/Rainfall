extends Area2D
class_name DeathZone

# Emits a signal when a drop has entered

signal on_drop_entered(drop: Node)



func _on_area_entered(area: Area2D) -> void:
	if (area is Drop):
		on_drop_entered.emit(area)
