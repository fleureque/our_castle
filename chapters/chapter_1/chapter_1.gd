extends Node2D

const STORY = {
	001: {"background": "",
	 "sprites": [], 
	"speaker": "Lady Isolde",
	"transcript": "How sorry I feel for him! 
	How I regret sending the poor man to hold the gate."},
	002: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "You blink, looking up at Lady Isolde."},
	003: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "She smiles tearfully at you, a wistful, sorrowful look in her eyes. "},
	004: {"background": "",
	"sprites": [],
	"speaker": "Lady Isolde", 
	"transcript" : "Yet another one has departed, lost to the Bell. 
	But what was I to have done? Tell me, child! What could I have done?"},
	005: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "She takes a handkerchief to the corner of her eye, dabbing 
	at it gently."},
	006: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "You feel a tinge of disgust creeping up your spine at her ‘remorse’. 
	This is what she always does. She knows! 
	She knows full well that she’s condemning them to death 
	when she sends them to the gate."},
	007: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "You swallow it down. After all, you’re complicit, aren’t you? 
	It’s thanks to their sacrifices that any of you can survive in this castle."},
	008: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "And it’s a natural fact of the world that the rich dictate 
	who lives and dies, isn’t it?"},
	009: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "In fact, you’re lucky. 
	Lucky that there's someone who takes on the unbearable task 
	of sending people to their doom."},
	010: {"background": "",
	"sprites": [],
	"speaker": "", 
	"transcript" : "You stare helplessly at the gate. 
	The castle is half-submerged beneath the waves. 
	You shudder as you think of how cold the man’s death must have been."},
}




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _unhandled_input(event: InputEvent) -> void:
	var line_info = {}
	if event.is_action_pressed("continue"):
		line_info = STORY[get_meta("line")]
		if line_info["background"]:
			$StoryElements/Background.texture = line_info["background"]
		
