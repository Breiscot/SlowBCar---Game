extends Node3D

var spawn_point: Vector3

func _ready():
	spawn_point = global_transform.origin

func _process(delta):
	# Tasto R per il respawn
	if Input.is_action_just_pressed("respawn"):
		respawn()

func respawn():
	global_transform.origin = spawn_point
