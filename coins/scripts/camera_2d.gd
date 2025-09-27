extends Camera2D

@onready var knight: CharacterBody2D = $"../Knight"
@onready var finn: CharacterBody2D = $"../Finn"

@export var min_zoom: float = 3
@export var max_zoom: float = 4
@export var zoom_speed: float = 2.0
@export var min_distance: float = 200.0
@export var max_distance: float = 800.0
@export var follow_speed: float = 2.0

func _process(delta: float) -> void:
	if not knight or not finn:
		return
	
	# Middle point between players
	var center = (knight.global_position + finn.global_position) / 2.0
	global_position = global_position.lerp(center, delta * follow_speed)

	# Distance between players
	var distance = knight.global_position.distance_to(finn.global_position)

	# Map distance to zoom factor
	var t = clamp((distance - min_distance) / (max_distance - min_distance), 0.0, 1.0)
	var target_zoom = lerp(Vector2.ONE * max_zoom, Vector2.ONE * min_zoom, t)

	# Smooth zoom
	zoom = zoom.lerp(target_zoom, delta * zoom_speed)
