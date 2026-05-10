extends Node3D

@export var goblin_musuh : PackedScene

var totalGoblin = 2 
var timeStart = false 

@onready var time  = $"Timer"
@onready var info: Label3D = $Label3D


func _process(delta: float) -> void:
	
	if get_child_count() <= totalGoblin and timeStart == false:
		time.start()
		info.text = "Spawn"
		timeStart = true


func _on_timer_timeout() -> void:
	var instance = goblin_musuh.instantiate()
	add_child(instance)
	timeStart = false
	info.text = ""
	
