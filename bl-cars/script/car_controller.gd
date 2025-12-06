extends VehicleBody3D


# Parametri del veicolo
@export var engine_power: float = 300.0
@export var brake_power: float = 50.0
@export var max_steer_angle: float = 0.4
@export var steer_speed: float = 3.0

# Variabili interne
var current_steer: float = 0.0
var current_speed: float = 0.0

# Le ruote
@onready var wheel_fl: VehicleWheel3D = $WheelFL
@onready var wheel_fr: VehicleWheel3D = $WheelFR
@onready var wheel_rl: VehicleWheel3D = $WheelRL
@onready var wheel_rr: VehicleWheel3D = $WheelRR


func _ready():
	# Nodo del gruppo "player"
	add_to_group("player")
	# Configura ruote anteriori come sterzanti
	wheel_fl.use_as_steering = true
	wheel_fr.use_as_steering = true

	#Configura ruote posteriori come motrici
	wheel_rl.use_as_traction = true
	wheel_rr.use_as_traction = true

func _physics_process(delta):
	# La velocità in km/h
	current_speed = linear_velocity.length() * 3.6


	steering = Input.get_axis("right", "left") * 0.4
	engine_force = Input.get_axis("back", "forward") * 100

	# Freno a mano
	if Input.is_action_pressed("handbrake"):
		brake = brake_power
	else:
		brake = 0.0

func get_speed_kmh() -> float:
	return current_speed
