extends PlayerUpgrade

@onready var pooled_spawner: PooledSpawner = $PooledSpawner

func _ready() -> void:
	get_tree().create_timer(1).timeout.connect(spawn)
	

func spawn():
	print(global_position)
	pooled_spawner.spawn().global_position = global_position
	get_tree().create_timer(1).timeout.connect(spawn)
