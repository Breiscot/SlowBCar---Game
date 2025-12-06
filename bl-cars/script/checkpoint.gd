extends Area3D

# L'ID del checkpoint (0, 1, 2, 3...) [non so se farò altro]
@export var checkpoint_id: int = 0

# Segnale emesso quando il veicolo passa nel checkpoint
signal checkpoint_passed(checkpoint_id: int, body: Node3D)

# Colori per stati diversi
var color_normal = Color(0, 1, 0, 0.3)			# Verde
var color_passed = Color(0, 0, 1, 0.3)			# Viola / Blu
var color_next = Color(1, 1, 0, 0.5)			# Giallo

# La Mesh visuale
@onready var visual: MeshInstance3D = $CheckpointVisual

func _ready():
	# Connetti il segnale body_entered
	body_entered.connect(_on_body_entered)

	# Imposta un colore iniziale
	set_checkpoint_color(color_normal)

func _on_body_entered(body: Node3D):
	# Controlla se é il giocatore
	if body.is_in_group("player"):
		print("Checkpoint ", checkpoint_id, " passato!")

		# Emetti il segnale
		checkpoint_passed.emit(checkpoint_id, body)

		# Cambia il colore a "passato"
		set_checkpoint_color(color_passed)

func set_checkpoint_color(color: Color):
	if visual and visual.material_override:
		visual.material_override.albedo_color = color

# Prossimo Checkpoint
func highlight_as_next():
	set_checkpoint_color(color_next)

# Resetta il colore (nuovo giro)
func reset_color():
	set_checkpoint_color(color_normal)
