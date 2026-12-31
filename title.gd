extends Node2D

const ABOUT = """Code by @fleureque (GitHub and itch.io)
Art by @sty.bry (instagram)
Coded in Godot, 2026-2027
A gothic visual novel about sacrifice and unfairness. 
(A bit melodramatic)"""

const HELP = """Use the 'enter' button to continue along the story (on your keyboard)
Type 'P' on your keyboard to access preferences."""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_about_button_pressed() -> void:
	change_visibility(ABOUT)
	
func _on_help_button_pressed() -> void:
	change_visibility(HELP)
	
func change_visibility(item):
	if not $TextContainer.visible:
		$TextContainer.visible = not $TextContainer.visible
	elif $TextContainer.visible and $TextContainer.text == item:
		$TextContainer.visible = not $TextContainer.visible
	$TextContainer.text = item

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://chapters/chapter_1/chapter1.tscn")
