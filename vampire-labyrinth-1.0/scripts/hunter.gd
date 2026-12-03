extends CharacterBody2D

@export var speed : float = 400.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("Left", "Right", "Up", "Down")
	velocity = direction * speed
	move_and_slide()
	play_directional_anim()

func play_directional_anim():
	if Vector2.RIGHT:
		animated_sprite_2d.play("idle_right")
	if Vector2.LEFT:
		animated_sprite_2d.play("idle_left")
	if Vector2.UP:
		animated_sprite_2d.play("idle_back")
	if Vector2.DOWN:
		animated_sprite_2d.play("idle_front")
