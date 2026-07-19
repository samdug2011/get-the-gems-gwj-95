extends Sprite3D

func _ready():
	texture = $SubViewport.get_texture()

func update(_value, _max_value):
	$SubViewport/HealthBar2D.update_health(_value)
