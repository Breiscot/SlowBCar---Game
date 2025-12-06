extends Node3D

signal lap_completed(lap_number: int, lap_time: float)
signal checkpoint_passed(checkpoint_id: int)

@export var total_checkpoints: int = 4

var current_checkpoint: int = 4
var current_lap: int = 0
var lap_start_time: float = 0.0
var lap_times: Array[float] = []
var race_started: bool = false

func _ready():
	# Connetti tutti i checkpoint
	for i in range(get_child_count()):
		var checkpoint = get_child(i)
		if checkpoint is Area3D:
			checkpoint.body_entered.connect(_on_checkpoint_entered.bind(i))

func start_race():
	race_started = true
	current_lap = 0
	current_checkpoint = 0
	lap_start_time = Time.get_ticks_msec() / 1000.0
	lap_times.clear()

func _on_checkpoint_entered(body: Node3D, checkpoint_id: int):
	if not race_started:
		return
	
	if body.is_in_group("player"):
		# Verifica che il checkpoint é giusto
		if checkpoint_id == current_checkpoint:
			checkpoint_passed.emit(checkpoint_id)
			current_checkpoint += 1

		# Giro completato?
		if current_checkpoint >= total_checkpoints:
			complete_lap()

func complete_lap():
	var current_time = Time.get_ticks_msec() / 1000.0
	var lap_time = current_time - lap_start_time

	current_lap += 1
	lap_times.append(lap_time)
	lap_completed.emit(current_lap, lap_time)

	# Reset per prossimo Giro
	current_checkpoint = 0
	lap_start_time = current_time

func get_best_lap() -> float:
	if lap_times.is_empty():
		return 0.0
	return lap_times.min()
