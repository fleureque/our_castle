extends Control
@onready var STORY = %StoryContainer.STORY

const HELP = """Enter: continue story
'C': hide and show chapter counter"""

var line_info = {}


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_meta("line", 1)
	set_meta("index", 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	
	if event.is_action_pressed("continue"):
		$CTC.play()
		var x = get_meta("line")
		var y = get_meta("index") 
		if x == len(STORY):



			get_tree().change_scene_to_file(%StoryContainer.next_path)
		line_info = STORY[x]
		if y == len(line_info["transcript"]) - 1:
			set_meta("line", x + 1)
			set_meta("index", 0)
			line_info = STORY[x + 1]
			load_info()
		else:
			set_meta("index", y + 1)
			append_line(y + 1)
			
	elif event.is_action_pressed("hide_chapter_inf"):
		$ChapterInfo.visible = not $ChapterInfo.visible
		
	elif event.is_action_pressed("help_display"):
		if not $TextContainer.visible:
			$TextContainer.visible = not $TextContainer.visible
		elif $TextContainer.visible and $TextContainer.text == HELP:
			$TextContainer.visible = not $TextContainer.visible
		$TextContainer.text = HELP
		

func append_line(y):
	$Transcript.text += " " + line_info["transcript"][y]

func load_info():
	if line_info["background"]:
		$Background.texture = load(line_info["background"])
	if not len(line_info["sprites"]) == 0:
		if line_info["sprites"][0]:
			$Sprite1.texture = load(line_info["sprites"][0])
		if line_info["sprites"][1]:
			$Sprite1.texture = load(line_info["sprites"][1])
		if line_info["sprites"][2]:
			$Sprite1.texture = load(line_info["sprites"][2])
	$CharacterName.text = line_info["speaker"]
	$Transcript.text = line_info["transcript"][0]
