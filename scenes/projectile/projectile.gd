extends CharacterBody2D

@export var speed: float = 300.0
@export var damage: float = 10.0
@export var enemy_projectile: bool = true
var target
var shooter
var direction: Vector2 = Vector2.ZERO

func _ready():
	if enemy_projectile:
		target = "player"
		shooter = "enemies"
	else:
		target = "enemies"
		shooter = "player"

func _physics_process(delta):
	velocity = direction * speed
	
	var collision = move_and_collide(velocity * delta)
	if collision:
		var body = collision.get_collider()
		if body.is_in_group(target):
			body.take_damage(damage)
		if not body.is_in_group(shooter):
			queue_free()
	
	move_and_slide()
