@tool
extends ConditionLeaf

@export var distance : float
@export_enum("Greater Than","Less Than Or Equal") var comparison : int
@onready var distance_squared := distance*distance

func tick(actor: Node, _blackboard: Blackboard) -> int:
	if Globals.current_player.global_position.\
	distance_squared_to(actor.global_position) > distance_squared:
		if comparison == 0:
			return SUCCESS
		else:
			return FAILURE
	else:
		if comparison == 0:
			return FAILURE
		else:
			return SUCCESS
