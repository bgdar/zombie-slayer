extends Node3D
@export var zombiesAnggry : PackedScene

enum SpawSeleksi{
	zombieNormal,
	zombieMarah,
	zombieAir,
}

var totalZombie = 3
var timeStart = false 

@onready var time  = $"Timer"
@onready var info: Label3D = $Label3D

func _process(delta: float) -> void:
	if get_child_count() <= totalZombie and timeStart == false:
		time.start()
		print("zombie spaw")
		info.text = "Spawn"
		timeStart = true

func _on_timer_timeout() -> void:
	var instance = zombiesAnggry.instantiate()
	add_child(instance)
	info.text = ""
	timeStart = false
