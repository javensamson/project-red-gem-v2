extends Node2D

@onready var animation = $AnimationPlayer
@onready var collision = $StaticBody2D/CollisionShape2D
@onready var area = $Area2D

var is_open = false

# Called when the node enters the scene tree for the first time.
func _ready():
	
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)
	animation.animation_finished.connect(_on_animation_finished)
	
	
func _on_body_entered(body):
	if body.is_in_group("player"):
		open_door()
	
	
func _on_body_exited(body):
	if body.is_in_group("player"):
		close_door()
		
		
func open_door():
	if is_open:
		return
		
	is_open = true
	animation.play("open_door")

func close_door():
	if not is_open:
		return
		
	is_open = false
	
	collision.set_deferred("disable", false)
	
	animation.play_backwards("open_door")
	

func _on_animation_finished(anim_name):
	
	if anim_name == "open_door" and is_open:
		collision.set_deferred("disabled", true)
