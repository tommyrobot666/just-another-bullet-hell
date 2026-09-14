extends CharacterBody2D

@export var acceleration : float
@export var max_speed : float
@export var friction : float

func _physics_process(delta: float) -> void:
	var input := Input.get_vector("left","right","up","down")
	
	velocity = lerp(velocity,input*max_speed,minf(acceleration*delta,1))
	#velocity = lerp(velocity,Vector2.ZERO,minf(friction*delta,1))
	velocity *= minf(friction*delta,friction)
	
	move_and_slide()
