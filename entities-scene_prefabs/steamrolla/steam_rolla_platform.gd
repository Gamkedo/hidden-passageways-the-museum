extends Node3D


func _on_play_stand_interactable_interaction_complete() -> void:
	$RoadChunk._on_asphalt_bomb_asphalt_bomb_exploded(
		$asphalt_bomb.global_position,
		3., # Explosion radius
		10 # amount to add
	)
	$asphalt_bomb.queue_free()
