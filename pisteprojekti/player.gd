extends CharacterBody2D

# Player movement
@export var speed: float = 250                 # Speed
@export var jump_force: float = -900           # Jump
@export var gravity: float = 1500              # Gravity
@export var max_jumps: int = 2                 # Double jump
@export var sprint_multiplier: float = 1.3     # 30% faster when sprinting
@export var fall_multiplier: float = 1.5       # Falling

var jumps_done: int = 0
var first_jump_done: bool = false

@onready var camera: Camera2D = get_parent().get_node("Camera2D")
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if velocity.y < 0:
		velocity.y += gravity * delta
	else:
		velocity.y += gravity * fall_multiplier * delta

	var dir: float = 0.0
	if Input.is_action_pressed("move_left"):
		dir -= 1.0
		sprite.flip_h = true
	if Input.is_action_pressed("move_right"):
		dir += 1.0
		sprite.flip_h = false

	var current_speed = speed
	if Input.is_action_pressed("sprint"):
		current_speed *= sprint_multiplier

	velocity.x = dir * current_speed

	if Input.is_action_just_pressed("jump"):
		if is_on_floor() or jumps_done < max_jumps:
			velocity.y = jump_force
			jumps_done += 1

			if not first_jump_done:
				if camera.has_method("start_scrolling"):
					camera.start_scrolling()
				first_jump_done = true

	move_and_slide()

	if is_on_floor():
		jumps_done = 0

	if dir != 0:
		sprite.play("move")
	else:
		sprite.stop()
