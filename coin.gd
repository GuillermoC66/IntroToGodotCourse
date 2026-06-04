extends Area2D


func _on_body_entered(body: Node2D) -> void:
	# Increase the player's size
	body.scale.x += 0.2
	body.scale.y += 0.2
	# Remove the coin
	queue_free()
