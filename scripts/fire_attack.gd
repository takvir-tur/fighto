extends Area2D

const SPEED = 500
var direction = 1 # 1 is Right, -1 is Left
var shooter_ref = null # Who shot this? (So we don't hit ourselves)

func _physics_process(delta):
	# Move in the direction we were given
	position.x += SPEED * delta * direction

# When we hit something (The Enemy's Hitbox)
func _on_area_entered(area):
	# Check if we hit a Hitbox (Player Body)
	# And make sure we aren't hitting the person who shot us
	if area.name == "Hitbox": # Ensure your player's hitbox is named "Hitbox" or check groups
		var victim = area.get_parent()
		
		if victim != shooter_ref:
			if victim.has_method("take_damage"):
				victim.take_damage(2) # Fireballs deal 2 damage!
			queue_free() # Destroy fireball

# If we hit a wall (CharacterBody or TileMap)
func _on_body_entered(body):
	if body != shooter_ref:
		queue_free()

# Delete if it flies off screen
func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
