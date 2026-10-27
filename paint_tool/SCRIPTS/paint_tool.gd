extends Node2D

var window_size : Vector2

func _ready():
	pass

func _process(delta):
	
	# Make canvas and UI position always centered relative to the window size
	window_size = get_viewport().size
	$Img.position = window_size/2
	$Camera2D.position = window_size/2
	$Panel.position.x = ($Img.position.x-$Img.image_size.x/2) - ($Panel.size.x)
	$Panel.position.y = (window_size.y/2)-$Panel.size.y/2
	
	
