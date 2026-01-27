extends CharacterBody2D

@export var HORIZONTAL_ACCELERATION := 100.0
@export var HORIZONTAL_DAMPENING := 100.0
@export var MAX_HORIZONTAL_VELOCITY := 370.0
@export var JUMP_VELOCITY := -500.0
@export var GRAVITY_MULTIPLER := 2.1
@export var TERMINAL_VELOCITY := 3000
@export var FRICTION := 100
@export var FLOOR_FRICTION := 100
@export var WALL_FRICTION := 100
@export var COYOTE_TIME := 10

@onready var animator = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		if velocity.y < TERMINAL_VELOCITY:
			velocity.y += get_gravity().y * delta * GRAVITY_MULTIPLER
		else:
			velocity.y = TERMINAL_VELOCITY


	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	

	var HorizontalInput = Input.get_axis("MoveLeft", "MoveRight")
	
	if Input.is_action_pressed("Walk"):
		HorizontalInput = HorizontalInput * 0.5

	animator.flip_h = HorizontalInput < 0
	
	if abs(HorizontalInput) < 0.6:
		animator.play("Walk")
	if abs(HorizontalInput) > 0.6:
		animator.play("Run")
	if HorizontalInput == 0:
		animator.play("Idle")
	
	if HorizontalInput != 0:
		velocity.x = move_toward(velocity.x, HorizontalInput * MAX_HORIZONTAL_VELOCITY, HORIZONTAL_ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, HORIZONTAL_DAMPENING * delta)

	move_and_slide()
