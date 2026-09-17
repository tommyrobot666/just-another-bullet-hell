@tool
extends ActionLeaf

func tick(actor: Node, blackboard: Blackboard) -> int:
	actor.shoot()
	return SUCCESS
