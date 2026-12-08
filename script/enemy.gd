extends CharacterBody2D

@export var health:int
@export var attack_cycle_duration:float=2
@export var attack_damage:float = 0.5
var heal_orb = preload("res://scene/healing_orb.tscn")


var player_is_in_range :bool 
var player
var player_is_attached:bool = false
var cooldown = 0.4
var cooldown_timer:float = 0.0
var is_attacking:bool=true


@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var animplayer: AnimationPlayer = $AnimationPlayer

func _ready():
	cycle_attack()

func _physics_process(delta):

	if cooldown_timer > 0:
		cooldown_timer -= delta
	
	if player != null:
		#when the player jump into this enemy it you attach onto the enemy and jumping damaga the enemy
		if player_is_attached == true:
			
			
			
			#move the player character into itself
			player.velocity = Vector2(0,0)
			player.global_position = global_position
			
			#damage player when is attacking is true
			if is_attacking == true:
				player.take_damage(attack_damage)
			
			
			#take damage when hitting space and attached with player
			if Input.is_action_just_pressed("jump") and cooldown_timer <= 0:
				health -= 1
				cooldown_timer = cooldown
				anim.stop()
				anim.play("hit")
				animplayer.stop()
				animplayer.play("hit")
				
				#codes that runs after enemy is dead
				if health <= 0:
					#give the player extra momentm after killed
					player.velocity.y = -500
					player.velocity.x = Input.get_axis("left","right") *200
					
					#delete the enemy
					player_is_attached = false
					await anim.animation_finished
					queue_free()
					
					#add the heal orb on its position after dying
					var heal = heal_orb.instantiate()
					add_sibling(heal)
					heal.global_position = global_position
					
					#add a buffer to the heal so it wont instantly heal and dissapearing after spawning
					var heal_buffer = Timer.new()
					heal_buffer.one_shot = true
					heal_buffer.wait_time = 0.01
					heal_buffer.start()
					await heal_buffer.timeout
			#chase the player
		else:
			follow_player(delta)

	#delete enemy when health is 0
	if health == 0 :
		anim.hide()
	move_and_slide()

#change the state between attacking and normal
func cycle_attack():
	$"attack Timer".wait_time = attack_cycle_duration
	$"attack Timer".start()
	if not is_attacking:
		is_attacking = true
		print("attacking")
		#add attacking animation here
		anim.play("attack")

	else:
		is_attacking = false
		#normal animation
		anim.play("hit")
		print("no")

func follow_player(d):
	print(player_is_in_range)
	if player_is_in_range == true :
		global_position = global_position.move_toward(player.global_position,85 * d)

func _on_area_2d_body_entered(body):
	
	player_is_attached = true


func _on_attack_timer_timeout():
	cycle_attack()


func _on_chasing_area_body_entered(body):
	player_is_in_range = true
	player = body


func _on_chasing_area_body_exited(body):
	player_is_in_range = false
