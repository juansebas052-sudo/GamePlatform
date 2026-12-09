class_name FV_PLAYER
extends CharacterBody2D

#FASE2
@export var attack_efect_scene: PackedScene
var facing_direction = 1

var is_attacking: bool = false
var is_hurt: bool = false
var vidas: int = 3
var es_invulnerable: bool = false




const SPEED = 130.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func create_attack_efect():
	var attack_efect = attack_efect_scene.instantiate()
	get_tree().current_scene.add_child(attack_efect)
	attack_efect.global_position = global_position + Vector2(8 * facing_direction, 1)
	attack_efect.get_node("Sprite2D").flip_h = facing_direction < 0


func _physics_process(delta: float) -> void:
	
	
	if Input.is_action_just_pressed("ATACAR"):
		is_attacking = true
		create_attack_efect()
		animated_sprite_2d.play("atack")
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("SALTAR") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$sonidosalto.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("IZQUIERDA", "DERECHA")
	if direction < 0:
		animated_sprite_2d.flip_h = true
		facing_direction = -1
	elif direction > 0: 
		animated_sprite_2d.flip_h = false
		facing_direction = 1
		
	
	if not is_attacking and not is_hurt:
		if is_on_floor():
			if direction == 0:
				animated_sprite_2d.play("idle")
			else:
				animated_sprite_2d.play("run")
		else:
			animated_sprite_2d.play("jump")
			
		
		
	
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "atack":
		is_attacking = false
		
func recibir_dano(cantidad: int = 1) -> void:
	if es_invulnerable or is_hurt:
		return
		
	vidas -= cantidad
	get_tree().call_group("hud", "actualizar_vidas", vidas)
	
	if vidas <= 0:
		morir()
	else:
		es_invulnerable = true
		is_hurt = true
		$TimerInvulnerabilidad.start()
		
		animated_sprite_2d.material.set_shader_parameter("flash_modifier", 1.0)
		await get_tree().create_timer(0.15).timeout
		animated_sprite_2d.material.set_shader_parameter("flash_modifier", 0.15)
		
		animated_sprite_2d.play("hit damage")
		await animated_sprite_2d.animation_finished
		is_hurt = false

func _on_timerin_invulnerabilidad_timeout() -> void:
	es_invulnerable = false
	modulate.a = 1.0
func morir() -> void:
	es_invulnerable = true
	is_hurt = true
	# Detiene el movimiento horizontal del jugador al morir
	velocity.x = 0 
	
	animated_sprite_2d.play("death")
	await animated_sprite_2d.animation_finished
	get_tree().reload_current_scene()
