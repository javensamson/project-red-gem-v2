extends Node2D

@onready var laser_pistol: LaserPistol = $LaserPistol
@onready var label: Label = $AmmoUI/Label

func _process(delta: float) -> void:
	look_at(get_global_mouse_position())

func shoot():
	laser_pistol.shoot()
	
func _on_bullet_hit_enemy(body):
	body.take_damage(laser_pistol.damage)
