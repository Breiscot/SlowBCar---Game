extends Camera3D

var target: Node3D
var offset: Vector3 = Vector3(0, 5, -10)
var speed: float = 5.0

func _ready():
	if target == null:
		print("nessun target assegnato")
		
func _process(delta):
	if target:
		var target_transform = target.global_transform
		var target_position = target_transform.origin
		
		var new_camera_potision = target_position + target_transform.basis.xform(offset)
		
		global_transform.origin = global_transform.origin.lerp(new_camera_potision, speed * delta)
