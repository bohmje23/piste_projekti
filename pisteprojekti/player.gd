extends CharacterBody2D

# === Movement / Jump Variables ===
@export var speed: float = 250                  # Normal horizontal speed
@export var jump_force: float = -900    # Upward jump force
@export var gravity: float = 1500              # Gravity
@export var max_jumps: int = 2                 # Max jumps (double jump)
@export var sprint_multiplier: float = 1.3     # 30% faster when sprinting
@export var fall_multiplier: float = 1.5       # Multiplier for faster fall

# === Internal State ===
var jumps_done: int = 0
var first_jump_done: bool = false

# === Node References ===
@onready var camera: Camera2D = get_parent().get_node("Camera2D")
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# --- Apply gravity with faster fall ---
	if velocity.y < 0:
		# Going up
		velocity.y += gravity * delta
	else:
		# Falling faster
		velocity.y += gravity * fall_multiplier * delta

	# --- Horizontal movement ---
	var dir: float = 0.0
	if Input.is_action_pressed("move_left"):
		dir -= 1.0
		sprite.flip_h = true
	if Input.is_action_pressed("move_right"):
		dir += 1.0
		sprite.flip_h = false

	# --- Sprinting ---
	var current_speed = speed
	if Input.is_action_pressed("sprint"):
		current_speed *= sprint_multiplier

	velocity.x = dir * current_speed

	# --- Jumping ---
	if Input.is_action_just_pressed("jump"):
		if is_on_floor() or jumps_done < max_jumps:
			velocity.y = jump_force
			jumps_done += 1

			# Start camera scrolling on first jump
			if not first_jump_done:
				if camera.has_method("start_scrolling"):
					camera.start_scrolling()
				first_jump_done = true

	# --- Move player ---
	move_and_slide()

	# --- Reset jumps when on floor ---
	if is_on_floor():
		jumps_done = 0

	# --- Handle animations ---
	if dir != 0:
		sprite.play("move")
	else:
		sprite.stop()
