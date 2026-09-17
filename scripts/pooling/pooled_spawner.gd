@icon("res://addons/godot_state_charts/compound_state.svg")
class_name PooledSpawner
extends Node2D

enum SpawnFailure {
	DoNothing,
	RecycleOldest
}

signal pool_free(id:int)

@export var global_pool : StringName
@export var when_spawn_fails : SpawnFailure
@export_category("manual pool settings")
@export var instance_scene : PackedScene:
	set(x):
		instance_scene = x
		test_instance_scene()
@export var instance_location : Node2D = self:
	set(x):
		instance_location = x
		if instance_location is PooledInstanceLocation:
			change_pool_to(instance_location.pool_state)
@export var max_instances : int = 1000
## list of child_index, instance id is child_index
## aid = index of active_instances
## removal must be moving to free_instances
var active_instances : Array[int]
## look here when spawning from pool
## fid = index of free_instances
## removal must be moving to active_instances and setting node's id to new instance id 
var free_instances : Array[int]
# all_instances = instance_location.get_children()

func _ready() -> void:
	pool_free.connect(on_pool_free)
	
	if !global_pool.is_empty():
		instance_location = PooledSpawningPoolsGlobal.pools.get(global_pool)

func test_instance_scene() -> void:
	var test_instance = instance_scene.instantiate()
	assert(test_instance.has_signal("pool_free"),"Not a poolable instance")
	test_instance.free()

func spawn() -> Node2D:
	if active_instances.size() == max_instances:
		match when_spawn_fails:
			SpawnFailure.DoNothing:
				return null
			SpawnFailure.RecycleOldest:
				var id = active_instances[0]
				move_from_active_instances(0) # the first/oldest
				move_from_free_instances(0) # the only thing in list
				return get_active_instance(id)
	else:
		if free_instances.size() > 0:
			return on_pool_respawn(free_instances[0])
		else:
			var instance = instance_scene.instantiate()
			var id = instance_location.get_child_count()
			instance.connect("pool_free",func():
				pool_free.emit(id))
			active_instances.append(id)
			instance_location.add_child(instance)
			instance.owner = instance_location.owner
			return instance
	return null

func get_active_instance(id:int) -> Node2D:
	return instance_location.get_child(id)

func get_free_instance(id:int) -> Node2D:
	return instance_location.get_child(id)

func on_pool_free(id:int) -> void:
	var instance:Node2D = get_active_instance(id)
	instance.hide()
	instance.process_mode = Node.PROCESS_MODE_DISABLED
	move_from_active_instances(active_instances.find(id))

func on_pool_respawn(id:int) -> Node2D:
	var instance:Node2D = get_free_instance(id)
	instance.show()
	instance.process_mode = Node.PROCESS_MODE_INHERIT
	move_from_free_instances(free_instances.find(id))
	return instance

func move_from_active_instances(aid:int) -> void:
	free_instances.append(active_instances.get(aid))
	active_instances.remove_at(aid)

func move_from_free_instances(fid:int) -> void:
	active_instances.append(free_instances.get(fid))
	free_instances.remove_at(fid)

func change_pool_to(pool_state:PoolState):
	instance_scene = pool_state.instance_scene #copy a ref (no sync)
	max_instances = pool_state.max_instances #copy (no sync)
	active_instances = pool_state.active_instances #ref
	free_instances = pool_state.free_instances #ref
	if (pool_state.instance_location != null):
		instance_location = pool_state.instance_location #ref
