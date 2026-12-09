extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		print("Game over")
		# Actualiza el contador visual a 0 vidas
		get_tree().call_group("hud", "actualizar_vidas", 0)
		timer.start()

func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()
