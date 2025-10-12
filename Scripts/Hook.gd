extends Node2D

@export var hook_length: float = 800.0
@export var hook_strength: float = 600.0
@export var cooldown: float = 1.0

@onready var ray: RayCast2D = $HookRay
@onready var player: CharacterBody2D = $".."
@onready var line: Line2D = $Line2D

var last_hit: Vector2
var hook_timer: float = cooldown
var hook_ready: bool = true

func _ready() -> void:
	line.visible = false

func _physics_process(delta: float) -> void:
	var pressed_hook: bool = Input.is_action_pressed("hook") 
	ray.target_position = (get_local_mouse_position().normalized()) * hook_length
	
	if(pressed_hook and hook_ready):
		if(ray.is_colliding() and not ray.get_collider().is_in_group("Player")):
			hook_timer = 0
			line.visible = true
			hook_ready = false
			
			last_hit = ray.get_collision_point()
			var hook_dir = player.global_position.direction_to(last_hit)
			
			player.velocity = hook_dir * hook_strength
	
	line.set_point_position(1, to_local(last_hit))
	if(hook_timer <= cooldown):
		hook_timer += delta
		line.modulate = Color(1,1,1, 1 - (hook_timer/cooldown) * 1.2)
	else:
		line.visible = true
		hook_ready = true
	
