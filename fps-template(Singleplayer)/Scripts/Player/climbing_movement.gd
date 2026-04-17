class_name ClimbingMovement
extends Node


@export var player: Player

var cur_wall_normal: Vector3
var cur_wall_hit: Vector3

func check_can_climb():
	if player.climb_ray.is_colliding():
		return true
	return false


func set_orientation():
	var offset := 1
	var wall_hit = player.climb_position_ray.get_collision_point()
	var wall_normal = player.climb_position_ray.get_collision_normal()
	var target_pos = wall_hit + (wall_normal.normalized() * offset)
	target_pos.y = target_pos.y - 1
	player.global_position = target_pos
	
	cur_wall_hit = wall_hit
	cur_wall_normal = cur_wall_normal


func get_move_dir():
	var right_dir = cur_wall_normal.cross(Vector3.UP).normalized()
	var left_dir = -right_dir


func climb_move():
	var move_dir = Vector3.ZERO
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	print(input_dir)
	var move_amount = input_dir.x
	var right_dir = cur_wall_normal.cross(Vector3.UP).normalized()
	var wall_move = right_dir * move_amount * 1000
	
	player.velocity.x = wall_move.x
	player.velocity.y = wall_move.y
	
	player.move_and_slide()
	
