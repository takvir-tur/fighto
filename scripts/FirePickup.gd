extends Area2D




func _on_body_entered(body: Node2D) -> void:
	# Check if the body is a player (has the power_up function)
	if body.has_method("activate_fire_power"):
		body.activate_fire_power()
		queue_free() # Delete the icon after pickup
