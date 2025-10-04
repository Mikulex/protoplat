extends Node2D

@export var length: float = 800.0

@onready var line: Line2D = $Line2D
@onready var ray: RayCast2D = $HookRay
@onready var player: CharacterBody2D = $".."

var last_hit: Vector2

func _process(delta: float) -> void:
	if(Input.is_action_pressed("hook")):
		ray.target_position = (get_local_mouse_position().normalized()) * length
		if(ray.is_colliding()):
			last_hit = ray.get_collision_point()
	line.points[1] = to_local(last_hit)
		
