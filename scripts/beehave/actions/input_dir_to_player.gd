@tool
extends ActionLeaf

@export var invert : bool = false
@export var orbit : bool = false

func tick(actor: Node, _blackboard: Blackboard) -> int:
	actor.input = actor.global_position\
	.direction_to(Globals.current_player.global_position)
	if orbit:
		actor.input = (actor.input.rotated(PI) + actor.input).normalized()
	if invert:
		actor.input *= -1
	return SUCCESS
