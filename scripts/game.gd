extends Node

func _ready() -> void:
	DialogueManager.show_dialogue_balloon(preload("res://dialogue/test.dialogue"))
