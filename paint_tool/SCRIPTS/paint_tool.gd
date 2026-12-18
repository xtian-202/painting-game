extends Node2D

var window_size : Vector2i
var window_size_x : int
var window_size_y : int

func _ready():
	pass

func _process(delta):
	
	# Make canvas and UI position always centered relative to the window size
	window_size = get_viewport().size
	window_size_x = get_viewport().size.x
	window_size_y = get_viewport().size.y
	
	$Img.position.x = window_size_x/1.25
	$Img.position.y = window_size_y/2
	$Camera2D.position = window_size/2
	$Panel.position.x = ($Img.position.x-$Img.image_size.x/2) - ($Panel.size.x)
	$Panel.position.y = (window_size.y/2)-$Panel.size.y/2
	$Model.position.x = window_size_x/2.75
	$Model.position.y = window_size_y/2
	$Img/PaintModeLabel.global_position.x = window_size_x/1.25
	$Img/PaintModeLabel.global_position.y = window_size_y/5
	
	
