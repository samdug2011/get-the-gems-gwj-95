extends Camera3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var player:CharacterBody3D = get_tree().current_scene.get_node("SceneHolder/World/Player")
	global_position.x = player.global_position.x
	global_position.z = player.global_position.z
	global_rotation.y = player.global_rotation.y
