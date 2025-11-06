extends Camera2D
@onready var Player = $"../Player"
@export var camera: camera_state
enum camera_state {FOLLOW, PANNING}

func _process(delta):
	match camera: 
		camera_state.FOLLOW: 
			camera_follow()
		camera_state.PANNING:
			camera_panning()

func camera_panning():
	anchor_mode = Camera2D.ANCHOR_MODE_FIXED_TOP_LEFT
	position = Player.position
	var x = floor(position.x /320) * 320
	var y = floor(position.y /180) * 180
	
	
	position = Vector2(x,y)
	
	var tween := create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position", Vector2(x,y), 0.10)
	
func camera_follow():
	anchor_mode = Camera2D.ANCHOR_MODE_DRAG_CENTER
	position = Player.position 
