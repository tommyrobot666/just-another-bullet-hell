extends CharacterBody2D

@export var acceleration : float
@export var max_speed : float
@export var friction : float

@onready var starting_bullet: BulletUpgrade = $OwnedUpgrades/StartingBullet

func _ready() -> void:
	Globals.current_player = self
	starting_bullet.upgrade_ready()

func _physics_process(_delta: float) -> void:
	var input := Input.get_vector("left","right","up","down")
	
	if input.length_squared() > 0:
		velocity = velocity.lerp(input*max_speed,acceleration)
	else:
		velocity = velocity.lerp(Vector2.ZERO,friction)
	
	move_and_slide()
