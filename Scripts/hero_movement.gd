extends CharacterBody3D

var health = 10
const SPEED = 3.0
const SPRINT_SPEED = 5.5
const JUMP_VELOCITY = 4.5
var sprinting = false
var mouse_sensitivity = 0.002
var collected_artifacts = 0
var artifacts_to_collect = 10
var special_ability_reload = 0.0
var special_ability_last_reload = 1.0
var special_ability_reload_speed = 1.0
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	$HUD/MarginContainer/ArtifactsBar.update_health(0)
func got_hit():
	health -= 1
	$HUD/MarginContainer/HeartBar.update_health(health)
	if health <= 0:
		get_tree().change_scene_to_file("res://Scenes/death.tscn")
	$HitSFX.play()
func collect_artefact():
	collected_artifacts += 1
	$HUD/MarginContainer/ArtifactsBar.update_health(collected_artifacts)
	if collected_artifacts >= artifacts_to_collect:
		get_tree().change_scene_to_file("res://Scenes/win.tscn")
	$PickupSFX.play()
func _input(event):
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		$Camera3D.rotate_x(-event.relative.y * mouse_sensitivity)
		$Camera3D.rotation.x = clampf($Camera3D.rotation.x, -deg_to_rad(70), deg_to_rad(70))
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_parent().get_node("PauseMenu").visible = true
	if event.is_action_pressed("shoot"):
		shoot()
	if event.is_action_released("special_ability"):
		special_ability()

func shoot():
	$ShootSound.play()
	$Camera3D/RayCast3D.force_raycast_update()	
	if $Camera3D/RayCast3D.is_colliding():
		var collider: Node3D = $Camera3D/RayCast3D.get_collider()
		if collider.has_method("got_hit"):
			collider.got_hit()
	$AnimationPlayer.play("flare")

func special_ability():
	special_ability_last_reload = special_ability_reload
	var mobs:Array = get_tree().get_nodes_in_group("bats")
	for mob in mobs:
		var dir = global_position.direction_to(mob.global_position)
		if dir.dot(-global_basis.z) > 0.5:
			if mob.global_position.distance_squared_to(global_position) < special_ability_reload:
				mob.queue_free()
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if Input.is_action_pressed("sprint"):
		sprinting = true
	else:
		sprinting = false
	if Input.is_action_pressed("special_ability"):
		special_ability_reload += special_ability_reload_speed/special_ability_last_reload
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("leftward", "rightward", "forward", "backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		if sprinting:
			velocity.x = direction.x * SPRINT_SPEED
			velocity.z = direction.z * SPRINT_SPEED
			if !$FootstepAudioSprint.playing:
				$FootstepAudioSprint.play()
			$FootstepAudioWalk.stop()
		else:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
			if !$FootstepAudioWalk.playing:
				$FootstepAudioWalk.play()
			$FootstepAudioSprint.stop()
	else:
		$FootstepAudioWalk.stop()
		$FootstepAudioSprint.stop()
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	if health == 0:
		print("YOU DEAD!")
	move_and_slide()
