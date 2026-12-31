extends Node2D

const STORY = {1: {'background': '',
'sprites': [],
'speaker': 'Lady Isolde',
'transcript': ['How sorry I feel for him! How boundless my regret is!']},
2: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['This again.', ' You wearily look at the Lady.']},
3: {'background': '',
'sprites': ["", "", "res://images/sprites/isolde/isolde_sad.png"],
'speaker': '',
'transcript': ['Her hands are clutched over her mouth, a wistful, sorrowful look in her eyes.']},
4: {'background': '',
'sprites': [],
'speaker': 'Lady Isolde',
'transcript': ['Oh dear, oh dear! But what was I to do? Tell me, warden! What could I have done?']},
5: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['She dabs at the corner of her eye gently with a handkerchief.']},
6: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['Ah, this again - what she always does.', ' She knows! She knows full well that, by sending them to the gate, she condemns the proxies to death.']},
7: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['Well.', ' You’re complicit, aren’t you? You wouldn’t be alive if it wasn’t for sacrifice upon sacrifice.', ' And that’s why you’re willing to turn a blind eye to what goes on behind the scenes.']},
8: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['In fact, you’re lucky.', ' Lucky that she’s the one who takes on the unbearable task of sending people to their doom.']},
9: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['You stare helplessly at the gate.', ' The castle is half-submerged beneath the waves.', ' You shudder as you think of how cold the man’s death must have been.']},
10: {'background': '',
'sprites': ["res://images/sprites/isolde/isolde_smiling.png", "", ""],
'speaker': 'Lady Isolde',
'transcript': ['Shall we return now, warden?']},
11: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['You nod.']},
12: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['You trudge behind her.', ' The waves slosh against the walls of the castle before you.', ' They look so real, but they’ll be gone, just like that, in a snap of a finger.']},
13: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['Before you can think any more, you shake your head, suddenly nauseous.', ' How many bodies are piled under that water? How many seasons has it been?']},
14: {'background': '',
'sprites': ["res://images/sprites/isolde/isolde_sad.png", "", ""],
'speaker': 'Lady Isolde',
'transcript': ['Are you alright, warden?']},
15: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['She looks at you, eyebrows creased gently.']},
16: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['You swallow, then nod.']},
17: {'background': '',
'sprites': [],
'speaker': 'Warden',
'transcript': ['Yes, Lady Isolde.']},
18: {'background': '',
'sprites': ["res://images/sprites/isolde/isolde_smiling.png", "", ""],
'speaker': '',
'transcript': ['She smiles back.']},
19: {'background': '',
'sprites': [],
'speaker': 'Lady Isolde',
'transcript': ['Good.']},
20: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['As much as you hate her, you can’t help but understand her.', ' Actually, do you have the right to hate her?']},
21: {'background': '',
'sprites': [],
'speaker': '',
'transcript': ['You’d do no different if you were in her position.', ' It’s not her fault.', ' It’s the Bell’s fault.']},
}

var line_info = {}


func load_info():
	if line_info["background"]:
		$StoryElements/Background.texture = line_info["background"]
	if line_info["sprites"]:
		if line_info["sprites"][0]:
			$StoryElements/Sprite1.texture = load(line_info["sprites"][0])
		if line_info["sprites"][1]:
			$StoryElements/Sprite1.texture = load(line_info["sprites"][1])
		if line_info["sprites"][2]:
			$StoryElements/Sprite1.texture = load(line_info["sprites"][2])
	$StoryElements/CharacterName.text = line_info["speaker"]
	$StoryElements/Transcript.text = line_info["transcript"][0]
	
func append_line(y):
	$StoryElements/Transcript.text += " " + line_info["transcript"][y]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_meta("line", 001)
	set_meta("index", 0)


func _unhandled_input(event: InputEvent) -> void:
	
	if event.is_action_pressed("continue"):
		$StoryElements/CTC.play()
		var x = get_meta("line")
		var y = get_meta("index")
		if x == len(STORY):
			get_tree().change_scene_to_file("res://chapters/chapter_2/chapter2.tscn")
		line_info = STORY[x]
		if y == len(line_info["transcript"]) - 1:
			set_meta("line", x + 1)
			set_meta("index", 0)


			line_info = STORY[x + 1]
			load_info()
		else:
			set_meta("index", y + 1)
			append_line(y + 1)
		
