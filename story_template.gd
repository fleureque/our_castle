extends Node2D

const STORY = {}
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
	start_chapter()

func start_chapter():
	set_meta("line", 001)
	set_meta("index", 0)
	

func _unhandled_input(event: InputEvent) -> void:
	
	if event.is_action_pressed("continue"):
		
		
		var x = get_meta("line")
		var y = get_meta("index")
		if x == len(STORY):
			pass#switch to new chapter!
		line_info = STORY[x]
		if y == len(line_info["transcript"]) - 1:
			set_meta("line", x + 1)
			set_meta("index", 0)


			line_info = STORY[x + 1]
			load_info()
		else:
			set_meta("index", y + 1)
			append_line(y + 1)
		
