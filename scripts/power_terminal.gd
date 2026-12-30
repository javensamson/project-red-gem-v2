extends Area2D

@export var emergency_sys: Node2D
@export var canvas_modulate: CanvasModulate

var power_restored = false


# Called when the node enters the scene tree for the first time.
func _ready():
	body_entered.connect(_on_body_entered)
	
	
func _on_body_entered(body):
	
	if not body.is_in_group("player"):
		return
		
	if power_restored:
		return
			
	power_restored = true
	
	emergency_sys.stop_emergency()
	
	canvas_modulate.color = Color.WHITE
