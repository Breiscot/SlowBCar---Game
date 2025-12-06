extends CanvasLayer

@onready var speed_label: Label = $Control/SpeedPanel/VBoxContainer/SpeedLabel
@onready var lap_label: Label = $Control/LapPanel/VBoxContainer/LapLabel
@onready var current_time_label: Label = $Control/LapPanel/VBoxContainer/CurrentTimeLabel
@onready var best_time_label: Label = $Control/LapPanel/VBoxContainer/BestTimeLabel

var player_car: VehicleBody3D
var checkpoint_system: Node3D
var race_start_time: float = 0.0

func _ready():
	race_start_time = Time.get_ticks_msec() / 1000.0

func setup(car: VehicleBody3D, checkpoint: Node3D):
	player_car = car
	checkpoint_system = checkpoint

	if checkpoint_system:
		checkpoint_system.lap_completed.connect(_on_lap_completed)

func _process(_delta):
	if player_car and player_car.has_method("get_speed_kmh"):
		var speed = player_car.get_speed_kmh()
		speed_label.text = "%d km/h" % int(speed)

	# Aggiorna tempo corrente
	var current_time = Time.get_ticks_msec() / 1000.0 - race_start_time
	current_time_label.text = "Tempo: " + format_time(current_time)

func _on_lap_completed(lap: int, lap_time: float):
	lap_label.text = "Giro: %d" % lap

	if checkpoint_system:
		var best = checkpoint_system.get_best_lap()
		best_time_label.text = "Migliore: " + format_time(best)

func format_time(time_seconds: float) -> String:
	var minutes = int(time_seconds) / 60
	var seconds = int(time_seconds) % 60
	var milliseconds = int((time_seconds - int(time_seconds)) * 1000)
	return "%02d:%02d.%03d" % [minutes, seconds, milliseconds]
