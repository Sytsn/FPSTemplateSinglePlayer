extends PlayerState

func enter(previous_state_path: String, data := {}) -> void:
	print("Climbing")
	player.climbing_movement.set_orientation()


func physics_update(delta: float) -> void:
	player.climbing_movement.climb_move() 
	
	if Input.is_action_just_released("action_1"):
		finished.emit(IDLE)
