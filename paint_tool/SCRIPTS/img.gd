extends Sprite2D

# onready variables
@onready var current_color : ColorRect = $"../Panel/Current-Color"
# the starting size of the brush outline (Scale 0.025) equals a brush size of 20
@onready var brush_outline = $BrushOutline

# export variables
@export var paint_color : Color = Color.WHITE:
	set(value):
		paint_color = value
		current_color.color = value
		update_brush()
@export var brush_size := 20:
	set(value):
		brush_size = value
		update_brush()
@export var brush_texture : Texture2D
@export var paint_mode : bool = false

# regular variables
var img : Image
var brush_img : Image
var image_size : Vector2i
var window_size_x : int
var window_size_y : int

## main functions

func _ready():
	# set brush outline size to be accurate compared to brush size
	brush_outline.scale = Vector2(0.025, 0.025)
	
	# establish canvas size
	print(get_viewport().size)
	window_size_x = get_viewport().size.x
	window_size_y = get_viewport().size.y
	image_size = Vector2i((window_size_x * 0.25), (window_size_y*0.45))
	
	# create player canvas
	img = Image.create_empty(image_size.x, image_size.y, false, Image.FORMAT_RGBA8)
	img.fill(Color.WHITE)
	texture = ImageTexture.create_from_image(img)
	update_brush()
	
	# set paint_mode to off
	paint_mode = false

func _process(delta):
	brush_guide()
	update_paint_mode_label()

# This function applies the players painting to the canvas
func paint_text(pos):
	var rsize = brush_size + 5
			
	img.blend_rect(brush_img, brush_img.get_used_rect(), pos - Vector2(brush_size/2.0, brush_size/2.0))
	
# This function updates the brush size
func update_brush():
	brush_img = brush_texture.get_image()
	var rsize = brush_size + 5
	brush_img.resize(rsize, rsize)
	
	for x in brush_img.get_size().x:
		for y in brush_img.get_size().y:
			var cc = brush_img.get_pixel(x, y)
			brush_img.set_pixel(x, y, paint_color * cc)

# This function handles anything related to player input
func _input(event: InputEvent):
	
	if event is InputEventMouseButton:
		
		# rather than have the player hold down the left mouse button in order to paint, which I find distracting
		# having a paint_mode toggle lets the player now toggle when they're painting on or off
		# when paint mode is true, the players strokes are consistent and flow
		if paint_mode == false and event.pressed and event.is_echo() == false and event.button_index == MOUSE_BUTTON_RIGHT:
			paint_mode = true
			
			if paint_mode == true:
				var localpos = to_local(event.position)
				var imgpos = localpos - offset + get_rect().size/2.0
				
				paint_text(imgpos)
				texture.update(img)
		
		elif paint_mode == true and event.pressed and event.is_echo() == false and event.button_index == MOUSE_BUTTON_RIGHT:
			paint_mode = false
			
	if event is InputEventMouseMotion:
		
		if paint_mode == true:
			var localpos = to_local(event.position)
			var imgpos = localpos - offset + get_rect().size/2.0
			
			if event.relative.length_squared() > 0:
				var num := ceili(event.relative.length())
				var target_pos = imgpos - event.relative
				
				for i in num:
					imgpos = imgpos.move_toward(target_pos, 1.0)
					paint_text(imgpos)
					
			texture.update(img)

# This function adds an outline depending on the brush that the player is using, which will appear when the player mouse is over the canvas and will guide them on where they're about to paint
func brush_guide():
	
	var player_mouse_pos = get_global_mouse_position()
	var imgpos = $".".position
	var image_size = $".".image_size
	var min_x = imgpos.x - (image_size.x/2)
	var max_x = imgpos.x + (image_size.x/2)
	var min_y = imgpos.y - (image_size.y/2)
	var max_y = imgpos.y + (image_size.y/2)
	
	if (player_mouse_pos.x >= min_x and player_mouse_pos.x <= max_x) and (player_mouse_pos.y >= min_y and player_mouse_pos.y <= max_y):
		
		# Set brush outline to follow the player's cursor
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
		brush_outline.position = get_local_mouse_position()
		brush_outline.show()
		
	else:
		
		# Hide the player mouse cursor on the screen, so it only shows the brush outline
		brush_outline.hide()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	# Scale the brush guide to match the size of the player's brush
	if brush_size == 5:
		brush_outline.scale = Vector2(0.010, 0.010)
	elif brush_size == 10:
		brush_outline.scale = Vector2(0.015, 0.015)
	elif brush_size == 15:
		brush_outline.scale = Vector2(0.020, 0.020)
	elif brush_size == 20:
		brush_outline.scale = Vector2(0.025, 0.025)
	elif brush_size == 25:
		brush_outline.scale = Vector2(0.030, 0.030)
	elif brush_size == 30:
		brush_outline.scale = Vector2(0.035, 0.035)
	elif brush_size == 35:
		brush_outline.scale = Vector2(0.040, 0.040)
	elif brush_size == 40:
		brush_outline.scale = Vector2(0.045, 0.045)

# update label that shows whether the player is in paint mode or not
func update_paint_mode_label():
	var label_on = load("res://ASSETS/DEBUG ASSETS/paint-mode-on.png")
	var label_off = load("res://ASSETS/DEBUG ASSETS/paint-mode-off.png")
	
	if paint_mode == true:
		$PaintModeLabel.texture = label_on
	elif paint_mode == false:
		$PaintModeLabel.texture = label_off



## signal functions
func _on_h_slider_value_changed(value: float):
	brush_size = value

## in progress functions
func update_canvas():
	
	# This code currently doesn't work because, while it does succeed in redrawing the canvas to be
	# correctly scaled to the player's window, it redraws the canvas every frame, which erases any
	# changes that the player made to the canvas. 
	window_size_x = get_viewport().size.x
	window_size_y = get_viewport().size.y
	image_size = Vector2i((window_size_x * 0.25), (window_size_y*0.45))
	
	img = Image.create_empty(image_size.x, image_size.y, false, Image.FORMAT_RGBA8)
	img.fill(Color.WHITE)
	texture = ImageTexture.create_from_image(img)
	update_brush()
	
