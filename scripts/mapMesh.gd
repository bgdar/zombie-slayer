extends MultiMeshInstance3D

@export var player: NodePath
@export var spawn_radius: float = 20.0       # Radius area spawn
@export var expand_threshold: float = 10.0   # Jarak dari tepi untuk trigger expand
@export var instance_density: int = 500      # Jumlah instance
@export var item_scale: Vector3 = Vector3(1, 1, 1)

var player_node: Node3D
var last_center: Vector3 = Vector3.ZERO
var current_radius: float = 20.0

#func _ready():
	#player_node = get_node(player)
	#_generate_instances(player_node.global_position)
#
#func _process(_delta):
	#if not player_node:
		#return
	#
	#var player_pos = player_node.global_position
	#var dist_from_center = Vector2(player_pos.x - last_center.x, 
								   #player_pos.z - last_center.z).length()
	#
	## Trigger expand saat karakter mendekati tepi area
	#if dist_from_center > current_radius - expand_threshold:
		#_expand_and_regenerate(player_pos)
#
#func _expand_and_regenerate(new_center: Vector3):
	#current_radius += spawn_radius * 0.5  # Perluas radius
	#current_radius = clamp(current_radius, spawn_radius, spawn_radius * 3.0)
	#last_center = new_center
	#_generate_instances(new_center)
#
##func _generate_instances(center: Vector3):
	##multimesh.instance_count = instance_density
	##
	##for i in instance_density:
		### Posisi acak dalam lingkaran
		##var angle = randf() * TAU
		##var dist = sqrt(randf()) * current_radius  # sqrt untuk distribusi merata
		##
		##var x = center.x + cos(angle) * dist
		##var z = center.z + sin(angle) * dist
		##var y = _get_surface_height(x, z)  # Sesuaikan ke terrain
		##
		##var transform = Transform3D()
		##transform.origin = Vector3(x, y, z)
		##transform = transform.scaled(item_scale)
		##
		##multimesh.set_instance_transform(i, transform)
	##
	#last_center = center
