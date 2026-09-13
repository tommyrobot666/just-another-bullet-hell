extends Control

@export var textBox : DialogueLabel
@export var nameBox : DialogueLabel
@export var continueIndicator : CanvasItem

@export var nextAction : StringName = &"ui_accept"
@export var skipAction : StringName = &"ui_cancel"

@export var dialogueResource : DialogueResource

var dialogueLine : DialogueLine
var textDone := false

func _ready() -> void:
	textBox.skip_action = skipAction

func start(newDialogueResource:DialogueResource=null,cue:String=""):
	if newDialogueResource:
		self.dialogueResource = newDialogueResource
	
	dialogueLine = await dialogueResource.get_next_dialogue_line(cue)
	show()
	grab_focus()
	next()

func next():
	textDone = false
	continueIndicator.hide()
	
	textBox.dialogue_line = dialogueLine
	nameBox.dialogue_line = {"text":dialogueLine.character}
	
	await textBox.finished_typing
	continueIndicator.show()
	dialogueLine = await dialogueResource.get_next_dialogue_line(dialogueLine.next_id)
	textDone = true
	
