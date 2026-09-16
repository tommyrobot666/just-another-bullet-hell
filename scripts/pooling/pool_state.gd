class_name PoolState
extends Resource

@export var instance_scene : PackedScene
@export var max_instances : int = 1000
var active_instances : Array[int]
var free_instances : Array[int]

var instance_location:Node2D
