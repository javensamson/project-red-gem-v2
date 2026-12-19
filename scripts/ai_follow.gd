
extends CharacterBody2D

@export var speed: float = 150.0
@export var target: Node2D
var player: Node2D
@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(_delta: float) -> void:
	target = player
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
	move_and_slide()
