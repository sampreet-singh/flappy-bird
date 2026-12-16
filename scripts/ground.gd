extends Area2D

const SPEED : float = -100.0

var is_moving : bool = false

@onready var sprites : Array[Sprite2D] = [$Sprite2D, $Sprite2D2]

func start_moving() -> void:
	is_moving = true

func stop_moving() -> void:
	is_moving = false
	
func _process(delta: float) -> void:
	if not is_moving:
		return
		
	for sprite in sprites:
		sprite.position.x += SPEED * delta
		
		var width : float = sprite.texture.get_width()
		
		if sprite.position.x <= -width / 2:
			sprite.position.x += width * 2
