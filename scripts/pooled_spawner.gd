@icon("res://addons/godot_state_charts/compound_state.svg")
class_name PooledSpawner
extends Node2D

enum SpawnFailure {
	DoNothing,
	RecycleOldest
}

signal pool_free(id:int)

@export var instance_scene : PackedScene
@export var instance_location : Node2D = self
@export var max_instances : int = 1000
@export var when_spawn_fails : SpawnFailure
## list of child_index, instance id is index of it's child_index in list
## removal must be moving to free_instances
var active_instances : Array[int]
## look here when spawning from pool
## removal must be moving to active_instances and setting node's id to new instance id 
var free_instances : Array[int]
# all_instances = instance_location.get_children()

func _ready() -> void:
	var test_instance = instance_scene.instantiate()
	assert(test_instance.has_signal("pool_free"))
	## idk if these methods are needed
	#assert(test_instance.has_method(&"set_pool_id"),"Not a poolable instance")
	#assert(test_instance.get_method_argument_count(&"set_pool_id")==1,"Not a poolable instance")
	#assert(test_instance.has_method(&"set_pool_freed"),"Not a poolable instance")
	#assert(test_instance.get_method_argument_count(&"set_pool_freed")==1,"Not a poolable instance")
	#
	test_instance.free()

func spawn() -> Node2D:
	if active_instances.size() == max_instances:
		match when_spawn_fails:
			SpawnFailure.DoNothing:
				return null
			SpawnFailure.RecycleOldest:
				move_from_active_instances(0) # the first
				move_from_free_instances(0)
	return null

func get_active_instance(id:int) -> Node2D:
	return instance_location.get_child(active_instances.get(id))

func get_free_instance(fid:int) -> Node2D:
	return instance_location.get_child(free_instances.get(fid))

func on_pool_free(id:int) -> void:
	var instance:Node2D = get_active_instance(id)
	instance.hide()
	instance.process_mode = Node.PROCESS_MODE_DISABLED
	move_from_active_instances(id)

func on_pool_respawn(fid:int) -> Node2D:
	var instance:Node2D = get_free_instance(fid)
	instance.show()
	instance.process_mode = Node.PROCESS_MODE_INHERIT
	move_from_free_instances(fid)
	return instance

func move_from_active_instances(id:int) -> void:
	## idk if these methods are needed
	#var instance:Node2D = get_active_instance(id)
	#instance.set_pool_id(free_instances.size()) #fid
	#instance.set_pool_freed(true)
	free_instances.append(active_instances.get(id))
	active_instances.remove_at(id)

func move_from_free_instances(fid:int) -> void:
	## idk if these methods are needed
	#var instance:Node2D = get_free_instance(fid)
	#instance.set_pool_id(active_instances.size())
	#instance.set_pool_freed(false)
	active_instances.append(free_instances.get(fid))
	free_instances.remove_at(fid)
