extends CharacterBody2D

@export var acceleration : float
@export var max_speed : float
@export var friction : float

var input : Vector2

func _physics_process(_delta: float) -> void:
	
	if input.length_squared() > 0:
		velocity = velocity.lerp(input*max_speed,acceleration)
	else:
		velocity = velocity.lerp(Vector2.ZERO,friction)
	
	move_and_slide()

func shoot():
	print("shooted")
