extends Node3D
@export var mob_scene:PackedScene
@export var init_mob_number:float  = 50
@export var spawn_path_follow:PathFollow3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(init_mob_number):
		var mob = mob_scene.instantiate()
		add_child(mob)
		mob.global_position = Vector3(randi_range(-100,100), 0, randi_range(-100,100))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
