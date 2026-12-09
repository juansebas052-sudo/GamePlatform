class_name FV_ATTACK_EFECT
extends Area2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var sprite_2d: Sprite2D = $Sprite2D

var direction = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio_stream_player_2d.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if sprite_2d.flip_h == true:
		direction = -1
	else:
		direction = 1
	

	position.x += direction * 200 * delta


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigos"):
		body.morir()
		queue_free()
