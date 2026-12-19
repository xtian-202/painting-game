extends Node2D

var window_size : Vector2i
var window_size_x : int
var window_size_y : int

func _ready():
	
	# sets chat button to "on" so player can interact with it
	$chat_button.toggle_mode = true
	
	
func _process(delta):
	
	window_size = get_viewport().size
	window_size_x = get_viewport().size.x
	window_size_y = get_viewport().size.y
	
	$chat_button.position = window_size/2
	
	if $chat_button.button_pressed == true:
		#DialogueManager.show_example_dialogue_balloon(load("res://DIALOGUE/test.dialogue"), "start")
		DialogueManager.show_dialogue_balloon_scene("res://SCENES/test_balloon.tscn", load("res://DIALOGUE/test.dialogue"), "start")
		$chat_button.button_pressed = false
