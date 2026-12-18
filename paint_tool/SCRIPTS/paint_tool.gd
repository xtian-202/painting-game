extends Node2D

# viewport / player screen dimensions
var window_size : Vector2i
var window_size_x : int
var window_size_y : int

# node variables
@onready var img = $Img
@onready var camera = $Camera2D
@onready var panel = $Panel
@onready var model = $Model
@onready var paint_model_label = $Img/PaintModeLabel

func _ready():
	pass

func _process(delta):
	
	# Make canvas and UI position always centered relative to the window size
	window_size = get_viewport().size
	window_size_x = get_viewport().size.x
	window_size_y = get_viewport().size.y
	
	img.position.x = window_size_x/1.25
	img.position.y = window_size_y/2
	camera.position = window_size/2
	panel.position.x = (img.position.x-img.image_size.x/2) - (panel.size.x)
	panel.position.y = (window_size.y/2)-panel.size.y/2
	model.position.x = window_size_x/2.75
	model.position.y = window_size_y/2
	paint_model_label.global_position.x = window_size_x/1.25
	paint_model_label.global_position.y = window_size_y/5
	
	
