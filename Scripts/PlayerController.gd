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
			print("gravity")
		else:
			velocity.y = TERMINAL_VELOCITY
			print("terminal")


	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	

	var HorizontalInput = Input.get_axis("MoveLeft", "MoveRight")
	
	if Input.is_action_pressed("Walk"):
		HorizontalInput = HorizontalInput * 0.5

	animator.flip_h = HorizontalInput < 0
	
	if HorizontalInput < 0.5:
		animator.play("Walk")
	if abs(Input.get_axis("MoveLeft", "MoveRight")) > 0.5 && Input.is_action_pressed("Walk") == false:
		animator.play("Run")
	if Input.get_axis("MoveLeft", "MoveRight") == 0:
		animator.play("Idle")
	
	if velocity.x > MAX_HORIZONTAL_VELOCITY && HorizontalInput != 0:
		velocity.x = MAX_HORIZONTAL_VELOCITY
	elif  HorizontalInput != 0:
		velocity.x += HorizontalInput * HORIZONTAL_ACCELERATION
	if HorizontalInput == 0 && velocity.x > 0:
		velocity.x -= HORIZONTAL_DAMPENING;
	if HorizontalInput == 0 && velocity.x < 0:
		velocity.x += HORIZONTAL_DAMPENING;

	move_and_slide()
