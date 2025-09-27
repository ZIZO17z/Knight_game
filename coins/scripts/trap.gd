extends Area2D

@onready var collision_shape: CollisionShape2D = $CollisionShape2D


func _on_body_entered(player: Node2D) -> void:
	player.queue_free()
	queue_free()
