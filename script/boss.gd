extends CharacterBody2D

var split_attack = preload("res://scene/attacks/split_attack.tscn")
var target_attack = preload("res://scene/attacks/target_attack.tscn")

@export_file("*.tcsn") var main_scene : String = "res://scene/world.scn"
@onready var player = $"../non boos nodes/Player"
@onready var anim = $AnimatedSprite2D
@onready var animplayer: AnimationPlayer = $"../non boos nodes/AnimationPlayer"
var player_is_attacking
var is_blocking_attack : bool = false
var damage_mult : float



# Called when the node enters the scene tree for the first time.
func _ready():
	Global.use_boss_respawn = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	if Input.is_action_pressed("jump") :
		get_player_charge()
	
	#for testing,delete later
	#if Input.is_action_just_pressed("ui_left"):
		#the comment under here spawn the spliting
		#add_child(split_attack.instantiate())
		#add the targetting
		#var attack = target_attack.instantiate()
		#add_child(attack)
		#attack.get_player($"../non boos nodes/Player")
	
	#played when the boss is blocking attack
	if is_blocking_attack == true:
		anim.play("blocking")
		animplayer.play("shield")
	else:
		anim.play("default")
		animplayer.play("lower")
	
	
	
	#to check if the player is attacking when the boss is blocking
	if player_is_attacking == true:
		#if the boss is blocking the player will get damaged when trying to attack it
		if not is_blocking_attack:
			damaged()
		else:
			damage_player(30)
	
	if Global.player_health <1 :
		get_tree().call_deferred("change_scene_to_file",main_scene)
	
	die()
	
	

#attacks funcs
func cycle_attacks():
	var attack_type = randi_range(0,1)
	
	match attack_type:
		0:
			split()
		1:
			target()

func die():
	if Global.boss_health < 1:
		queue_free()

func split():
	$"../thunder attack".play()
	var attack = split_attack.instantiate()
	attack.global_position = global_position
	add_child(attack)
	
	$RemoteTransform2D.remote_path = ^""
	
	
	attack.top_level = true
	$RemoteTransform2D.update_position = false
	$RemoteTransform2D.update_scale = false
	$RemoteTransform2D.remote_path = $RemoteTransform2D.get_path_to(attack)


func target():
	var attack = target_attack.instantiate()
	$RemoteTransform2D.remote_path = ^""
	add_child(attack)
	attack.top_level = true
	$RemoteTransform2D.update_position = false
	$RemoteTransform2D.update_scale = true
	$RemoteTransform2D.remote_path = $RemoteTransform2D.get_path_to(attack)
	attack.get_player($"../non boos nodes/Player")
	await get_tree().create_timer(1.40).timeout
	$"../thunder attack".play()


#damages go here
#damage the player
func damage_player(dmg:float):
	player.take_damage(dmg)
	player_is_attacking = false


func get_player_charge():
	if not player  == null and player.is_on_floor:
		damage_mult = player.jump_charge

#played when the boss is damaged
func damaged():
	#more charge,more damage
	Global.boss_health -= 1.2 * damage_mult
	player_is_attacking = false

func block_attack():
	is_blocking_attack = not is_blocking_attack


#signals go under here

func _on_attack_area_body_entered(body):
	player_is_attacking = true


func _on_block_timer_timeout():
	is_blocking_attack = not is_blocking_attack 


func _on_attack_cycle_timeout():
	cycle_attacks()


func _on_kill_area_body_entered(body):
	Global.player_health = 0
	Global.boss_health = 100
