extends PointLight2D

@export var min_energy: float = 0.5
var max_energy: float = 1.0
@export var pulse_speed: float = 1.0

func _ready():
	max_energy = energy
	pulse()

func pulse():
	var tween = create_tween()
	tween.set_loops()

	tween.tween_property(self, "energy", max_energy, pulse_speed)
	tween.tween_property(self, "energy", min_energy, pulse_speed)
