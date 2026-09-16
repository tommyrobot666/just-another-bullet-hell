extends PlayerUpgrade

@onready var pooled_spawner: PooledSpawner = $PooledSpawner

func _ready() -> void:
	get_tree().create_timer(1).timeout.connect(spawn)
	

func spawn():
	print(global_position)
	var spawned := pooled_spawner.spawn()
	# I just realised this made position 0 because 
	# realitive position is 0 away from global_position 
	# when it's a child of the player
	spawned.global_position = global_position
	get_tree().create_timer(1/(level+1.0)).timeout.connect(spawn)
