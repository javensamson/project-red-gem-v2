extends Node2D

@onready var lights = $EmergencyLights.get_children()
@onready var alarm = $Alarm
@onready var timer = $Pulser

@export var pulse_interval = 12.86
@export var min_energy = 0.15
@export var max_energy = 1.5

# Called when the node enters the scene tree for the first time.
func _ready():
	timer.wait_time = pulse_interval
	timer.timeout.connect(pulse)
	timer.start()
	pulse()
	

func pulse():
	alarm.play()
	
	for light in lights:
		if light is PointLight2D:
			var tween = create_tween()
			
			tween.tween_property(
				light, "energy", max_energy, 0.15
			)
			
			tween.tween_property(
				light, "energy", min_energy, 0.85
			)
			
