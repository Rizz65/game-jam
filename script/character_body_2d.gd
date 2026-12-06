extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var animplayer: AnimationPlayer = $AnimationPlayer

const SPEED = 50
const airspeed = 300
const jump_velocity = -100
var jump_charge:float

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += 1925 * delta

	var current_speed = SPEED if is_on_floor() else airspeed


	# Add walk
	if velocity.x > 0 or velocity.x < 0:
		anim.play("walk")
	else:
		anim.play("idle")

	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.x = 0
		jump_charge += 0.25
		anim.play("charge")
		animplayer.play("charge")
	if Input.is_action_just_released("jump") and is_on_floor():
		animplayer.play("slackoff")
		velocity.y = jump_velocity * jump_charge 
		print(jump_charge)
		jump_charge = 0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("left", "right")
	if direction:
		if not Input.is_action_pressed("jump"):
			velocity.x = direction * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)

	move_and_slide()

	if direction == 1.0:
		anim.flip_h = false
	elif direction == -1.0:
		anim.flip_h = true

	if velocity.y < 0:
		anim.play("jump")
	elif velocity.y > 0:
		anim.play("fall")
