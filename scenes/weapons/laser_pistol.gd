extends Node2D
class_name LaserPistol

const MAX_AMMO = 8
const FIRE_RATE = 0.5
const BULLET = preload("uid://df5xmnfnsnhvo")
@onready var shoot_sound: AudioStreamPlayer2D = $ShootSound
@onready var muzzle_flash: PointLight2D = $MuzzleFlash
@onready var blast: AnimatedSprite2D = $Blast
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer

@export var damage = 75.0
var current_ammo

func _ready() -> void:
	current_ammo = MAX_AMMO
	timer.wait_time = FIRE_RATE


func _process(delta: float) -> void:
	if get_global_mouse_position().x < global_position.x:
		sprite_2d.flip_v = true
	else:
		sprite_2d.flip_v = false


func shoot():
	if current_ammo > 0 and timer.is_stopped():
		shoot_sound.play()
		timer.start()
		blast.play("shoot")
		muzzle_flash.enabled = true
		await get_tree().create_timer(0.05).timeout
		muzzle_flash.enabled = false
		var bullet = BULLET.instantiate()
		get_tree().current_scene.add_child(bullet)
		bullet.global_position = global_position
		bullet.global_rotation = global_rotation
		
		bullet.hit_enemy.connect(_on_hit_enemy)
		current_ammo -= 1

func _on_hit_enemy(body):
	body.take_damage(damage)
	
	
