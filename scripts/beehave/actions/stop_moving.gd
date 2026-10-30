@tool
extends ActionLeaf

func tick(actor: Node, _blackboard: Blackboard) -> int:
	actor.input = Vector2.ZERO
	return SUCCESS
