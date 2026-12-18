@icon("res://addons/beehave/icons/action.svg")
class_name PlayerUpgrade
extends Node2D

@export var level : int:
	set(x):
		level = x
		level_up()

func level_up() -> void:
	#throw
	assert(false, "This function must be overrided")

## Delay creating any extra nodes, ...etc unless it's needed
func upgrade_ready() -> void:
	assert(false, "This function must be overrided")
