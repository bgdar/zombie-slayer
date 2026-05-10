extends CharacterBody3D

# mari buat gobline ai
enum Status{
	serang,
	idle,
	mengejar,
	mati
}


var state   : Status = Status.idle
var darah = 15
var kecepatan = 2
var akserasi = 10
var demage = 5
var uang : int =  2
var exp = 3 # guanakn untuk player nantik
var grafitasi = 9.8
var target : Node3D = null # ke mana goblin mengejar

# export agar bisa di gunakan di inpekstor goblin ( caracterBody3D)
@export var navAgent : NavigationAgent3D 
@export var animasiPlayer : AnimationPlayer


func  goblin() :
	# pendanda aja untuk di cek di playter
	pass

#func  perilaku() -> void :
	#if state == Status.idle :
		#print("idle")
		#velocity = Vector3.ZERO # tidak mengejar
	#elif state == Status.mengejar :
		#print("mengejar")
		#velocity = Vector3.ZERO # tidak mengejar
	#elif state == Status.serang:
		#print("serang")
		#velocity = Vector3.ZERO # tidak mengejar
	#elif state == Status.mati :
		#print("goblin mati")
		#velocity = Vector3.ZERO # tidak mengejar

# method ini sudah di hubungkan ke animasi key , jadi saat di animasi tertentu ini di panggil
func serang() -> void:
	target.darah -= demage
	print("darah target",target.darah)

func berikan_material() -> void :
	"""berikan material saat goblin di kalahkan"""
	target.exp += exp
	target.uang += uang


func  _process(delta: float) -> void:
	#perilaku()
	if darah <= 0 :
		state = Status.mati

func  _physics_process(delta: float) -> void:
	if not is_on_floor() :
		velocity.y -= grafitasi
	
	if state == Status.idle :
		 # velocity.y agar tidak mengambang
		velocity = Vector3(0,velocity.y,0)
		
		animasiPlayer.play("Idle")
	elif state == Status.mengejar  :
		# atur arah penglihatan target
		if  global_position.distance_to(target.global_position) > 0.1: # jika posisi goblin sama persis dengan targt
			look_at(Vector3(
			target.global_position.x, # goblin melihat ke ara player 
			global_position.y,  # # penglihatan goblin selalu berdasarkan ketinggian
			target.global_position.z
			),Vector3.UP,true) 
		
		# assign posisi target ( player )
		navAgent.target_position = target.global_position
		var direction : Vector3   = navAgent.get_next_path_position() - global_position # dekatkan target dengan goblin
		direction = direction.normalized() # agar konsiten dengan kecepatan
		velocity = velocity.lerp(direction * kecepatan , akserasi * delta)
		
		animasiPlayer.play("Walk")
	elif state == Status.serang :
		# saat menyerang juga melihat ke arah player
		if  global_position.distance_to(target.global_position) > 0.1: 
			look_at(Vector3(
			target.global_position.x, # goblin melihat ke ara player 
			global_position.y,  # # penglihatan goblin selalu berdasarkan ketinggian
			target.global_position.z
			),Vector3.UP,true) 
		
		animasiPlayer.play("Punch")
		velocity = Vector3.ZERO # tidak mengejar
	elif state == Status.mati :
		animasiPlayer.play("Die")
		velocity = Vector3.ZERO # tidak mengejar
		
	move_and_slide()
	


func _on_areaserangan_body_entered(body: Node3D) -> void:
	# has_method : untuk mengecek method yang masuk , jadi di player akan ada method player
	if body.has_method("player") and state != Status.mati : # jika yang masuk adalah user 
		state = Status.serang
func _on_areaserangan_body_exited(body: Node3D) -> void:
	# has_method : untuk mengecek method yang masuk , jadi di player akan ada method player
	if body.has_method("player")and state != Status.mati  : # jika yang masuk adalah user 
		state = Status.mengejar

func _on_areabergerak_body_entered(body: Node3D) -> void:
		# has_method : untuk mengecek method yang masuk , jadi di player akan ada method player
	if body.has_method("player") and state != Status.mati : # jika yang masuk adalah user 
		target = body # body di sini sama dengan player yang mendekat 
		state = Status.mengejar
func _on_areabergerak_body_exited(body: Node3D) -> void:
		if body.has_method("player") and state != Status.mati : # jika yang keluar adalah user 
			target = null
			state = Status.idle
