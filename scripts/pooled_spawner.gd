@icon("res://addons/godot_state_charts/compound_state.svg")
class_name PooledSpawner
extends Node2D

enum SpawnFailure {
	DoNothing,
	RecycleOldest
}

@export var instance_scene : PackedScene
## active ones will be stored in a child made at runtime
@export var active_location : Node = self
## pooled ones will be stored in a child made at runtime
@export var pool_location : Node = self
@export var max_instances : int = 1000
@export var when_spawn_fails : SpawnFailure
var oldest_child_index = 0

func _ready() -> void:
	var new_active_location = Node2D.new()
	active_location.add_child(new_active_location)
	active_location = new_active_location
	var new_pool_location = Node2D.new()
	pool_location.add_child(new_pool_location)
	pool_location = new_pool_location
	pool_location.hide()
	pool_location.process_mode = Node.PROCESS_MODE_DISABLED

func spawn() -> Node2D:
	if active_location.get_child_count() >= max_instances:
		match when_spawn_fails:
			SpawnFailure.DoNothing:
				return null
			SpawnFailure.RecycleOldest:
				return active_location.get_child(oldest_child_index)
	else:
		if pool_location.get_child_count() == 0:
			pool_location.add_child(instance_scene.instantiate())
		
		pool_location.get_child(0).reparent(active_location)
		return active_location.get_child(0)
	return null

func get_then_move_oldest_child_index() -> int:
	var last_oldest_child_index = oldest_child_index
	oldest_child_index = (oldest_child_index+1)%max_instances
	return last_oldest_child_index
