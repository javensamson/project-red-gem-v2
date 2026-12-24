extends Area2D

@export var speed = 800

func _process(delta):
	position += transform.x * speed * delta
	

func _on_body_entered(body):
	if body.is_in_group("enemies"):
		body.take_damage(20)
	queue_free()
	print("EWA")
