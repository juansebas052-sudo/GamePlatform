extends Area2D

@onready var sonido_moneda: AudioStreamPlayer = $SonidoMoneda
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

var recogida: bool = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador") and not recogida:
		recogida = true
		get_tree().call_group("hud", "sumar_moneda", 1)
		
		animated_sprite_2d.visible = false
		collision_shape_2d.set_deferred("disabled", true)
		
		sonido_moneda.play()
		await sonido_moneda.finished
		queue_free()
