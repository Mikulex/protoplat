extends CharacterBody2D

@export var max_speed: float
@export var acceleration: float
@export var braking: float
@export var jump_speed: float
@export var gravity: float
@export var walljump_pushback: float
@export var dash_strength: float
@export var dash_cooldown: float
@export var dash_duration: float

@onready var hook: Node2D = $Hook

var move_input: float

var dash_timer: float = dash_cooldown
var dash_ready: float = true

var dash_travel_timer: float = dash_duration
var is_dashing: float = false


func _physics_process(delta: float) -> void:
	move_input = Input.get_axis("move_left", "move_right")
	
	# Horizontal
	if(move_input != 0.0 and not is_dashing):
		velocity.x = lerp(velocity.x, max_speed * move_input, acceleration * delta)
	else:
		velocity.x = lerp(velocity.x, 0.0, braking * delta)
	
	# Jump handling
	if(Input.is_action_pressed("jump") and is_on_floor()):
		velocity.y = -jump_speed
	elif(Input.is_action_just_pressed("jump")
	and is_on_wall_only()):
		velocity.y = -jump_speed
		velocity.x = walljump_pushback * get_wall_normal().x
	elif(Input.is_action_pressed("dash") and dash_ready and (move_input != 0)):
		dash_ready = false
		is_dashing = true
		dash_timer = 0
		dash_travel_timer = 0
		velocity.x = move_input * dash_strength
		velocity.y = 0

	elif(not is_dashing):
		velocity.y += gravity*delta
		
	# cooldowns
	if(dash_timer <= dash_cooldown):
		dash_timer += delta
	else: 
		dash_ready = true
	
	if(dash_travel_timer <= dash_duration):
		dash_travel_timer += delta
	else: 
		is_dashing = false

	# Debug stuff
	if(is_dashing):
		modulate = Color.BLUE
	elif(is_on_wall_only()):
		modulate = Color.RED
	else:
		modulate = Color.WHITE
		
	move_and_slide()
