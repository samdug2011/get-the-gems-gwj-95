extends Node

func play_music(path_to_stream:String):
	if !$AudioStreamPlayer.stream == load(path_to_stream):
		$AudioStreamPlayer.stream = load(path_to_stream)
	$AudioStreamPlayer.playing = true
func load_scene(path_to_scene:String):
	var scene:PackedScene = load(path_to_scene)
	var instance = scene.instantiate()
	for child in $SceneHolder.get_children():
		child.queue_free()
	$SceneHolder.add_child(instance)

func _ready() -> void:
	load_scene("res://Scenes/start.tscn")
