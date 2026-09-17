@tool
extends ActionLeaf

@export var invert : bool

func tick(actor: Node, blackboard: Blackboard) -> int:
	actor.input = actor.global_position\
	.direction_to(Globals.current_player.global_position)
	if invert:
		actor.input *= -1
	return SUCCESS
