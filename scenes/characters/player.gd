
extends CharacterBody2D

@export var speed: float = 150.0
@onready var swing_sound: AudioStreamPlayer2D = $Pivot/Swing/Sword/SwingSound

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health = $HealthComponent
@onready var health_bar: ProgressBar = $HealthBar
@export var attack_damage: int = 40
@onready var pivot: Node2D = $Pivot
@onready var swing: Node2D = $Pivot/Swing
@onready var sword: Sprite2D = $Pivot/Swing/Sword
@onready var attack_area: Area2D = $Pivot/Swing/Sword/AttackArea
@onready var weapon: Node2D = $RangedWeapon
var aiming : bool = false

var attacking = false
var last_direction: String = "down"

func _ready():
	attack_area.monitoring = false
	sword.visible = false
	weapon.visible = false
	health.died.connect(_on_died)
	health.health_changed.connect(_on_health_changed)
	health_bar.max_value = health.max_health
	health_bar.value = health.current_health

func _on_health_changed(current_health: int, max_health: int) -> void:
	health_bar.max_value = max_health
	health_bar.value = current_health

func _input(_event):
	if not attacking and not aiming and Input.is_action_just_pressed("attack"):
		attack()
	if Input.is_action_pressed("aim"):
		weapon.visible = true
		aiming = true
	elif Input.is_action_just_released("aim"):
		weapon.visible = false
		aiming = false
	
func _physics_process(delta: float) -> void:
	weapon.look_at(get_global_mouse_position())
	var direction = Input.get_vector(
		"left",
		"right",
		"up",
        "down"
	)
	if direction != Vector2.ZERO:
		pivot.rotation = direction.angle()
	
	if not attacking:
		velocity = direction * speed

		if direction == Vector2.ZERO:
			animated_sprite.stop()
			return
		if abs(direction.x) > abs(direction.y):
			if direction.x > 0:
				last_direction = "right"
			else:
				last_direction = "left"
		else:
			if direction.y > 0:
				last_direction = "down"
			else:
				last_direction = "up"
	else:
		velocity = Vector2.ZERO

	animated_sprite.play(last_direction)
	move_and_slide()
	
 
func _on_died():
	#Global.reset_points()
	get_tree().reload_current_scene()

func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		if body.has_method("take_damage"):
			body.take_damage(attack_damage)

func take_damage(amount: int):
	health.take_damage(amount)

func attack() -> void:
	if attacking:
		return
	attack_area.monitoring = true
	attacking = true
	swing_sound.play()
	sword.visible = true
	var tween = create_tween()
	
	swing.rotation_degrees = -60
	
	tween.tween_property(
		swing,
		"rotation_degrees",
		60,
		0.2
	)
	tween.tween_callback(func():
		attack_area.monitoring = false
		sword.visible = false
		attacking = false
		swing.rotation_degrees = 0
		)
