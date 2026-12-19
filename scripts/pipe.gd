extends Area2D

const SPEED : float = -100.0

var is_moving : bool = false

func start_moving() -> void:
	is_moving = true
	
func stop_moving() -> void:
	is_moving = false

func _ready() -> void:
	var screen_height : float = get_window().size.y
	var ground_height : float = %Ground.get_node("Sprite2D").texture.get_height()
	
	const MAXIMUM : float = 100.0
	
	position.y = (screen_height - ground_height) + randf_range(-MAXIMUM, MAXIMUM)

func _process(delta: float) -> void:
	if not is_moving:
		return
		
	position.x += SPEED * delta
	
	var width : float = $Sprite2D.texture.get_width()
	
	if position.x <= -width/2:
		queue_free()
