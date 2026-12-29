extends CharacterBody2D

@onready var health: HealthComponent = $HealthComponent
@onready var beam_sound: AudioStreamPlayer2D = $BeamSound

@onready var health_bar: ProgressBar = $HealthBar
@export var knockback_force: float = 250.0
@export var knockback_friction: float = 1000.0
@export var stop_distance: float = 20.0
var knockback_velocity: Vector2 = Vector2.ZERO
@export var speed: float = 100.0
@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D
@onready var animated_sprite: AnimatedSprite2D = $Xeno
var player : CharacterBody2D
var idle = false
var in_attack_range = false
var can_shoot = true
var is_attacking = false
var is_knocked_back = false

func _ready() -> void:
	health.health_changed.connect(_on_health_changed)
	health.died.connect(_on_died)
	health_bar.max_value = health.max_health
	health_bar.value = health.current_health
	health_bar.hide()
	player = get_tree().get_first_node_in_group("player")

func follow(target):
	# Update destination
	nav_agent.target_position = target.global_position

	# Stop when destination is reached
	if nav_agent.is_navigation_finished():
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# Get the next point in the calculated path
	var next_position = nav_agent.get_next_path_position()

	# Calculate movement direction
	var direction = global_position.direction_to(next_position)

	# Move the enemy
	velocity = direction * speed
	
func _physics_process(delta):
	if player:
		if not idle and not is_attacking and not is_knocked_back:
			follow(player)
		else:
			velocity = Vector2.ZERO
		velocity += knockback_velocity
		knockback_velocity = knockback_velocity.move_toward(Vector2.ZERO, knockback_friction * delta)
		
		if in_attack_range and not is_attacking:
			is_attacking = true
			attack()
		
		move_and_slide()
		update_animation()	

func take_damage(amount: int):
	var knockback_direction = global_position.direction_to(player.global_position)
	knockback_velocity = -knockback_direction * knockback_force
	animated_sprite.play("knockback")
	is_knocked_back = true
	health.take_damage(amount)
	health_bar.show()

func _on_died():
	var tween = create_tween()
	ScoreManager.add_points(10)
	tween.tween_property(self, "scale", Vector2(1.3, 1.3), 0.15)
	tween.tween_property(self, "scale", Vector2(0.0, 0.0), 0.2)

	tween.tween_callback(queue_free)

	
func _on_health_changed(current_health: int, max_health: int):
	health_bar.max_value = max_health
	health_bar.value = current_health

func update_animation():
	if not is_knocked_back and not is_attacking:
		if abs(velocity.x) < 1.0:
			animated_sprite.play("idle")
		elif velocity.x < 0:
			animated_sprite.flip_h = true
			animated_sprite.play("move")
		else:
			animated_sprite.flip_h = false
			animated_sprite.play("move")
	
func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		health_bar.show()
		idle = false
		in_attack_range = true

func _on_attack_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		in_attack_range = false
		is_attacking = false
		health_bar.hide()


func attack():
	is_attacking = true
	print("ATTAC")
	animated_sprite.play("attack")

func _on_xeno_animation_finished() -> void:
	if animated_sprite.animation == "knockback":
		is_knocked_back = false
	if animated_sprite.animation == "attack":
		if in_attack_range:
			player.take_damage(5)
		is_attacking = false
