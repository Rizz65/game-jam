extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var animplayer: AnimationPlayer = $AnimationPlayer

const SPEED = 50
const airspeed = 100
const jump_velocity = -100
const mincharge = 7

@export var charge_speed:float
var jump_charge:float
var jumpdir:float
var aircontrol = 300

func _ready():
	pass

func _physics_process(delta):

	# Add the gravity.
	if not is_on_floor():
		velocity.y += 1200 * delta
	var current_speed = SPEED if is_on_floor() else airspeed

	# Add walk
	if velocity.x > 0 or velocity.x < 0:
		anim.play("walk")
	else:
		anim.play("idle")

	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.x = 0
		jump_charge += charge_speed
		anim.play("charge")
		animplayer.play("charge")
		jumpdir = Input.get_axis("left", "right")

	if Input.is_action_just_released("jump") and is_on_floor():
		animplayer.play("slackoff")
		velocity.y = jump_velocity * jump_charge
		velocity.x = jumpdir * max(jump_charge, mincharge) * 30
		jump_charge = 0

	# Get the input direction and handle the movement/deceleration.
	var direction = Input.get_axis("left", "right")
	if is_on_floor() and not Input.is_action_just_released("jump"):
		if direction:
			if not Input.is_action_pressed("jump"):
				velocity.x = direction * current_speed
		else:
			velocity.x = move_toward(velocity.x, 0, current_speed)
	elif not is_on_floor():
		if direction:
			velocity.x = move_toward(velocity.x, direction * airspeed, aircontrol * delta)
	move_and_slide()

	if direction == 1.0:
		anim.flip_h = false
	elif direction == -1.0:
		anim.flip_h = true

	if velocity.y < 0:
		anim.play("jump")
	elif velocity.y > 0:
		anim.play("fall")

func take_damage(damage):
	Global.player_health -= damage
	anim.play("hit")
	#run when the player died
	if Global.player_health < 1:
		Global.boss_health = 100 
		queue_free()
