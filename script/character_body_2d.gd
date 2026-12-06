extends CharacterBody2D


const SPEED = 450
const jump_velocity = -100
var jump_charge:float

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += 1925 * delta

	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.x = 0
		jump_charge += 0.25
		$AnimatedSprite2D.frame =0
	if Input.is_action_just_released("jump") and is_on_floor():
		$AnimatedSprite2D.frame =1
		velocity.y = jump_velocity * jump_charge 
		print(jump_charge)
		jump_charge = 0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("left", "right")
	if direction:
		if not Input.is_action_pressed("jump"):
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
