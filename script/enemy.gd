extends CharacterBody2D

@export var health: int
@export var attack_cycle_duration: float = 2
@export var attack_damage: float = 0.35
var heal_orb = preload("res://scene/healing_orb.tscn")

var player_is_in_range: bool
var player 
var player_is_attached: bool = false
var cooldown = 0.4
var cooldown_timer: float = 0.0


var is_attacking: bool = false
var is_hurt: bool = false
var is_dead: bool = false

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var animplayer: AnimationPlayer = $AnimationPlayer


func _ready():
	anim.animation_finished.connect(_on_anim_finished)
	$"attack Timer".wait_time = attack_cycle_duration
	$"attack Timer".start()
	update_animation()


func _physics_process(delta):
	if is_dead:
		return

	if cooldown_timer > 0:
		cooldown_timer -= delta

	if player != null :
		#when the player jump into this enemy it you attach onto the enemy and jumping damaga the enemy
		if player_is_attached:
			#move the player character into itself
			player.velocity = Vector2.ZERO
			player.global_position = global_position

			#damage player when is attacking is true
			if is_attacking:
				player.take_damage(attack_damage)

			#take damage when hitting space and attached with player
			if Input.is_action_just_pressed("jump") and cooldown_timer <= 0:
				health -= 1
				cooldown_timer = cooldown
				animplayer.stop()
				animplayer.play("hit")

				#codes that runs after enemy is dead
				if health <= 0:
					die()
				else:
					play_hit()
		#chase the player
		else:
			follow_player(delta)

	move_and_slide()


func update_animation():
	if is_dead or is_hurt:
		return

	var target = "attack" if is_attacking else "idle"
	if anim.animation != target or not anim.is_playing():
		anim.play(target)


func play_hit():
	is_hurt = true
	anim.stop()
	anim.play("hit")


func _on_anim_finished():
	if is_dead:
		return
	if anim.animation == "hit":
		is_hurt = false
	update_animation()


#change the state between attacking and normal
func cycle_attack():
	is_attacking = not is_attacking
	$"attack Timer".wait_time = attack_cycle_duration
	$"attack Timer".start()
	update_animation()


func die():
	is_dead = true
	player_is_attached = false

	#give the player extra momentm after killed
	player.velocity.y = -500
	player.velocity.x = Input.get_axis("left", "right") * 200

	anim.stop()
	anim.play("hit")
	await anim.animation_finished

	#add the heal orb on its position after dying
	var heal = heal_orb.instantiate()
	add_sibling(heal)
	heal.global_position = global_position

	#delete the enemy
	queue_free()


func follow_player(d):
	if player_is_in_range:
		global_position = global_position.move_toward(player.global_position, 85 * d)


func _on_area_2d_body_entered(body):
	player_is_attached = true

func _on_attack_timer_timeout():
	cycle_attack()


func _on_chasing_area_body_entered(body):
	player_is_in_range = true
	player = body


func _on_chasing_area_body_exited(body):
	player_is_in_range = false
