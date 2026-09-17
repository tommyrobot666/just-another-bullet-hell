class_name PooledInstanceLocation
extends Node2D

@export var pool_state : PoolState
@export var add_to_pools_global : bool

func _ready() -> void:
	PooledSpawningPoolsGlobal.pools.set(name,self)
