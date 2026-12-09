extends CharacterBody2D

const VELOCIDAD: float = 50.0
var direccion: int = 1 # 1 = derecha, -1 = izquierda
var esta_muerto: bool = false

@onready var detector_pared: RayCast2D = $DetectorPared
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite.play("idle")

func _physics_process(delta: float) -> void:
	if esta_muerto:
		return

	# Gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Patrullaje con RayCast2D: cambia de dirección al tocar una pared
	if detector_pared.is_colliding():
		cambiar_direccion()

	velocity.x = direccion * VELOCIDAD
	move_and_slide()

func cambiar_direccion() -> void:
	direccion *= -1
	detector_pared.target_position.x *= -1
	animated_sprite.flip_h = (direccion < 0)

# Daño al enemigo (pisotón en la cabeza)
func _on_zona_debil_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador") and not esta_muerto and body.velocity.y > 0:
		body.velocity.y = -300.0
		morir()

# Daño al jugador (choque lateral)
func _on_zona_daño_body_entered(body: Node2D) -> void:
	print("Toque detectado: ", body.name)
	if body.is_in_group("jugador") and not esta_muerto:
		body.recibir_dano(1)

func morir() -> void:
	esta_muerto = true
	$CollisionShape2D.set_deferred("disabled", true)
	$ZonaDebil/CollisionShape2D.set_deferred("disabled", true)
	# Si tu nodo en el árbol se llama ZonaDaño (con ñ), asegúrate de escribirlo igual aquí:
	$ZonaDaño/CollisionShape2D.set_deferred("disabled", true)
	
	animated_sprite.play("hit")
	await animated_sprite.animation_finished
	queue_free()
