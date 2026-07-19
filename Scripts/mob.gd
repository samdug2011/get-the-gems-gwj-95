extends CharacterBody3D

var max_health = 10
const SPEED = 5
var time_since_last_target_change = 0.0
var target:Vector3
var shift:Vector3
@export var visual_range = 10.0
@export var protected_range = 3.0
@export var avoidance_factor = 0.1
@export var matching_factor = 0.1
@export var centering_factor = 0.1
@export var left_margin = 5.0
@export var right_margin = 5.0
@export var top_margin = 5.0
@export var bottom_margin = 5.0
@export var turn_factor = 1
@export var move_speed = 5.0
func _ready():
	shift = Vector3(randf_range(1, -1), randf_range(1, -1), randf_range(1, -1))
func got_hit():
	queue_free()
func update_boids():
	var mobs:Array = get_tree().get_nodes_in_group("bats")
	var close:Vector3 = Vector3.ZERO
	var neighbouring_boids:int = 0
	var vel_avg:Vector3 = Vector3.ZERO
	var pos_avg:Vector3 = Vector3.ZERO
	for mob in mobs:
		if mob.global_position.distance_squared_to(global_position) < protected_range*protected_range:
			close += global_position -  mob.global_position
		if mob.global_position.distance_squared_to(global_position) < visual_range*visual_range:
			vel_avg += mob.velocity
			pos_avg += mob.global_position
			neighbouring_boids += 1
	vel_avg = vel_avg/neighbouring_boids
	pos_avg = pos_avg/neighbouring_boids
	velocity += (pos_avg-global_position)*centering_factor
	velocity += (vel_avg-velocity)*matching_factor
	velocity += close * avoidance_factor
func _physics_process(delta: float) -> void:
	target = get_tree().get_root().get_node("Root/SceneHolder/World/Player").global_position
	#velocity = velocity.limit_length(move_speed)
	update_boids()
	if target.distance_squared_to(global_position) < visual_range * visual_range:
		velocity += global_position.direction_to(target) * SPEED
	velocity *= delta
	look_at(global_position+velocity)
	$RayCast3D.force_raycast_update()
	if $RayCast3D.is_colliding():
		var collider: Node3D = $RayCast3D.get_collider()
		if collider.name == "Player":
			print("GOT PLayer")
			collider.got_hit()
			queue_free()
	if !is_queued_for_deletion():
		move_and_collide(velocity)
	
