extends GPUParticles2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	one_shot = true
	explosiveness = 1.0
	finished.connect(queue_free)
	restart()
