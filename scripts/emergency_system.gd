extends Node2D

@onready var lights = $EmergencyLights.get_children()
@onready var alarm = $Alarm
@onready var timer = $Pulser

# Controls the pulse interval
@export var pulse_interval = 1.37

# Constrols the max and min light brightness
@export var min_energy = 0.2
@export var max_energy = 1.5

# Called when the node enters the scene tree for the first time.
func _ready():
	# timer matches duration of the alarm (for now, i set it to length of the audio)
	timer.wait_time = pulse_interval
	
	timer.timeout.connect(pulse)
	timer.start()
	pulse()
	

func pulse():
	alarm.play()
	
	for light in lights:
		if light is PointLight2D:
			var tween = create_tween()
			
			# increas brightness
			tween.tween_property(
				light, "energy", max_energy, 0.15
			)
			
			#decrease brightness
			tween.tween_property(
				light, "energy", min_energy, 0.85
			)
			

# stop emergency system when the power is restored
func stop_emergency():
	timer.stop()
	alarm.stop()
	
	for light in lights:
		if light is PointLight2D:
			light.enabled = false
			
			
