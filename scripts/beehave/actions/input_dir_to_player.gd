@tool
extends ActionLeaf

@export var invert : bool = false
@export var orbit : bool = false
@export var random_if_exact_pos : bool = true

func tick(actor: Node, _blackboard: Blackboard) -> int:
	actor.input = actor.global_position\
	.direction_to(Globals.current_player.global_position)
	if random_if_exact_pos && actor.input == Vector2.ZERO:
		actor.input = Vector2.from_angle(randf()*TAU)
	if orbit:
		actor.input = (actor.input.rotated(PI) + actor.input).normalized()
	if invert:
		actor.input *= -1
	return SUCCESS
