extends GridContainer

@onready var painter_image : Sprite2D = $"../../Img"
@onready var current_color : ColorRect = $"../Current-Color"

var canvas_color : Color = Color.WHITE

func _ready():
	$"../Eraser".button_pressed = false
	
	for c:ColorRect in get_children():
		c.gui_input.connect(func(input):
			if input is InputEventMouseButton:
				if input.pressed and input.button_index == MOUSE_BUTTON_LEFT:
					$"../Eraser".button_pressed = false
					painter_image.paint_color = c.color
					current_color.color = c.color
)

func _on_eraser_toggled(toggled_on: bool):
	painter_image.paint_color = canvas_color
