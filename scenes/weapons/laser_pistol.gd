extends Node2D


const BULLET = preload("uid://df5xmnfnsnhvo")

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("attack") and Input.is_action_pressed("aim"):
		shoot()

func shoot():
	var bullet = BULLET.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.global_rotation = global_rotation
	
