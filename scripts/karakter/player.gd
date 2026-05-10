extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var garfitasi = ProjectSettings.get_setting("physics/2d/default_gravity");
# Global Variable 
var sensivity = 0.003

var onColldownSerangan = false 
var onColldownTusukan = false 

var uang = 10 
var darah = 50 
var maxXp = 50
var exp = 0 
var demage = 10

var targets  = []

# -------------ASSERT -------- 
@onready var camera = $"orang-pertama" # ambil node camera dengan  $ di scene ini 
@onready var animationPlayer: AnimationPlayer = $"player-scema/AnimationPlayer"
#@onready var animationBody: AnimationPlayer = $Sketchfab_Scene/AnimationPlayer

@onready var colldown_serangan: Timer = $colldownSerangan
@onready var coldown_tusukan: Timer = $coldownTusukan

# Control asets
@onready var uang_label : Label = $HUD/uang
@onready var exp_label : Label = $HUD/exp
@onready var bar_darah: TextureProgressBar = $"HUD/bar-darah"

func  player():
	# - gunakan sebagai petunjuk ke area enemy
	pass

# other function
func ganti_camera() -> void :
	if Input.is_action_just_pressed("ganti-camera"):
		if camera == $"orang-pertama" :
			camera = $kepala
			$"kepala/orang-ketiga".current = true
		else :
			camera = $"orang-pertama"
			$"orang-pertama".current = true
			
func serang() ->  void :
	# jalanakan animasi serang
	if Input.is_action_just_pressed("serang") and onColldownSerangan == false:
		animationPlayer.play("ayunan pedang");
		onColldownSerangan = true
		colldown_serangan.start()
	if Input.is_action_just_pressed("tusuk") and onColldownTusukan == false:
		animationPlayer.play("tusukan pedang");
		onColldownTusukan = true
		coldown_tusukan.start()
		
# ------- Animation Action -----
func berikan_demage_serangan() :
	""" Serangan untuk animasi pedang biasa"""
	print("BERIKAN SERANGAN EXECUSI")
	#targets.hp -= demage
	for enemy in targets :
		enemy.darah -= demage
func berikan_demage_tusukan() -> void :
	""" serangan untuk animais tusukan pedanh """
	print("BERIKAN Tusukan EXECUSI")
	for enemy in targets :
		enemy.darah -= demage * 2

# ----- 2d Canvas----
func Update_HUD() -> void :
	# hanya mengatur bar darah dan uang
	bar_darah.value = darah
	uang_label.text = str(uang)
	exp_label.text = str(exp)


# --- VIRTUAL METHOD ---------
#func  _input(event: InputEvent) -> void:

func _unhandled_input(event: InputEvent) -> void:
	# input mouse 
	if event is InputEventMouseMotion  : 
		# ubah posisi kamera
		rotate_y(-event.relative.x *  sensivity)
		camera.rotate_x(-event.relative.y * sensivity)
		camera.rotation.x = clamp(camera.rotation.x , deg_to_rad(-60),deg_to_rad(70)) # cmlap mengembalikan min dan max

func _ready() -> void:
	""" fn yang di execusi 1 kali (scene palyer siap ) saat game mulai"""
	bar_darah.max_value = 50
	
	$"orang-pertama".current = true
	# sembunyikan mouse
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func  _process(delta: float) -> void:
	# asset
	Update_HUD()
	
	# Action
	ganti_camera()
	serang()
	
	if darah <= 0 :
		print("player mati darah sekarang :",darah )
	
	# jika mouse stack da berhenti atau terjebak di tegah layar , kan bagaiman menghentikan game
	if Input.is_action_just_pressed("keluar"): # nantik ubah ke menu aja bgdar
		get_tree().quit() # keluar game
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump ( space )
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("kiri", "kanan", "depan", "belakang")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		if not animationPlayer.is_playing() and animationPlayer.current_animation != "walking_test" :
			animationPlayer.play("walking")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		if not animationPlayer.is_playing() and animationPlayer.current_animation != "still" :
			animationPlayer.play("still")
	
	move_and_slide()


# ----- Signal------
func _on_colldown_serangan_timeout() -> void:
	onColldownSerangan= false

func _on_coldown_tusukan_timeout() -> void:
	onColldownTusukan = false


func _on_zonaserangan_body_entered(body: Node3D) -> void:
	if body.has_method("goblin") :
		targets.append(body)
	if body.has_method("zombieAnggry") :
		targets.append(body)
func _on_zonaserangan_body_exited(body: Node3D) -> void:
	if body.has_method("goblin") :
			targets.erase(body)	
	if body.has_method("zombieAnggry") :
			targets.erase(body)
