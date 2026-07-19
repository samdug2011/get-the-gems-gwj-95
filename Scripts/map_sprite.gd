extends Sprite3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):  
	look_at(Vector3(global_position.z, 1000, global_position.x))
	global_rotation.y = get_parent().global_rotation.y
