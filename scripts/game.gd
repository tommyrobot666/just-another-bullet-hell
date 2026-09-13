extends Node

@onready var dialogue_balloon: CanvasLayer = $DialogueBalloon

func _ready() -> void:
	#DialogueManager.show_dialogue_balloon(preload("res://dialogue/test.dialogue"))
	dialogue_balloon.start(preload("res://dialogue/test.dialogue"))
