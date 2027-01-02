extends Node2D


const BULLET = preload("uid://df5xmnfnsnhvo")
@onready var shoot_sound: AudioStreamPlayer2D = $ShootSound
@onready var muzzle_flash: PointLight2D = $MuzzleFlash
@onready var blast: AnimatedSprite2D = $Blast
@onready var sprite_2d: Sprite2D = $Sprite2D

func _process(delta: float) -> void:
	if get_global_mouse_position().x < global_position.x:
		sprite_2d.flip_v = true
	else:
		sprite_2d.flip_v = false


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("attack") and Input.is_action_pressed("aim"):
		shoot()

func shoot():
	shoot_sound.play()
	blast.play("default")
	muzzle_flash.enabled = true
	await get_tree().create_timer(0.05).timeout
	muzzle_flash.enabled = false
	var bullet = BULLET.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.global_rotation = global_rotation
	
