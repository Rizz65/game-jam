extends Node2D

var is_split : bool = false
var down_Speed = 130
var horizontal_speed = 130
@export var damage = 30
var spawn_pos

# Called when the node enters the scene tree for the first time.
func _ready():
	$left.global_position = Vector2.ZERO
	$right.global_position = Vector2.ZERO


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not $down == null: 
		if $down.is_on_floor():
			$left.global_position = $down.global_position
			$right.global_position = $down.global_position
			
			$left.global_position.y = $down.global_position.y + 5
			$right.global_position.y = $down.global_position.y + 5
			$Timer.start()
			$down.queue_free()
			is_split = true
		else:
			$down.velocity.y = down_Speed
			$down.move_and_slide()
	
	if is_split == true:
		
		$left.velocity.x = -horizontal_speed
		$left.move_and_slide()
		
		$right.velocity.x = horizontal_speed
		$right.move_and_slide()
	
	



func get_spawn_pos(pos):
	spawn_pos = pos


func _on_attack_down_hit(body):
	body.take_damage(damage)

func _on_attack_left_hit(body):
	body.take_damage(damage)


func _on_attack_right_hit(body):
	body.take_damage(damage)


func _on_timer_timeout():
	queue_free()
