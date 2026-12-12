extends Area2D

@export_file("*.tscn") var boss_scene: String = "res://scene/boss.tscn"

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_body_entered(body):
	Global.boss_respawn_pos = $"boss respawn".global_position
	
	get_tree().call_deferred("change_scene_to_file",boss_scene)
	
