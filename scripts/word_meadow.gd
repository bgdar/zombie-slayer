extends Node3D

@onready var directional_light_3d: DirectionalLight3D = $DirectionalLight3D
@onready var world_environment: WorldEnvironment = $WorldEnvironment



@export var waktu : float = 60.0 * 60   # Durasi 1 hari dalam detik ( 1 jam )  # * 2 lagi untuk 2 jam
var waktu_sekarang: float = 0.0  # Rentang 0.0 - 1.0 (0=pagi, 0.5=siang, 1.0=malam)

#func _update_perputaran_matahari() -> void:
	## Rotasi X: -90° (terbit) → 90° (terbenam) → 270° (tengah malam)
	## Satu putaran penuh = 360° dalam 1 siklus hari
	#var angle_x = waktu_sekarang * 360.0 - 90.0
	#directional_light_3d.rotation_degrees = Vector3(angle_x, -30.0, 0.0)

func update_waktu(delta : float) -> void:
	waktu_sekarang = fmod(waktu_sekarang + delta / waktu, 1.0)
	var angle = waktu_sekarang * 360.0
	directional_light_3d.rotation_degrees = Vector3(
		  angle,          # X = naik turun (siang-malam)
		angle * 0.5,    # Y = berputar perlahan
		angle * 0.1     # Z = sedikit miring
	)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	waktu_sekarang = 6.0 / 24.0   # Mulai jam 06:00 pagi
  # current_time = 0.5          # Mulai tengah hari
  # current_time = 0.0          # Mulai tengah malam


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	update_waktu(delta)

	
