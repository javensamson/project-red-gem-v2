extends Area2D

@export var speed = 800
const BULLET_IMPACT = preload("uid://ct1kvtracpy4p")
signal hit_enemy(body)

func _process(delta):
	position += transform.x * speed * delta
	

func _on_body_entered(body):
	if body.is_in_group("enemies"):
		hit_enemy.emit(body)
	queue_free()
	# impact effect
	var instance = BULLET_IMPACT.instantiate() 
	instance.global_position = global_position
	get_tree().current_scene.add_child(instance)
