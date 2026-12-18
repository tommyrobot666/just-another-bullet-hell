class_name BulletUpgrade
extends PlayerUpgrade

@export var global_pool: StringName
@export var when_spawn_fails: PooledSpawner.SpawnFailure
@export var cooldown: float
@export_group("On Level Up", "level_up_")
@export var level_up_simple_cooldown_upgrade: bool = false
var pooled_spawner: PooledSpawner
var timer: Timer


func upgrade_ready() -> void:
	timer = Timer.new()
	add_child(timer)
	timer.wait_time = cooldown
	timer.timeout.connect(spawn)
	timer.start()
	
	pooled_spawner = PooledSpawner.new()
	pooled_spawner.global_pool = global_pool
	pooled_spawner.when_spawn_fails = when_spawn_fails
	add_child(pooled_spawner)

func spawn():
	var spawned := pooled_spawner.spawn()
	spawned.global_position = global_position

func level_up() -> void:
	if level_up_simple_cooldown_upgrade:
		timer.wait_time = cooldown/(level+1.0)
