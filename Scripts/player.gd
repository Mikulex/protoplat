extends CharacterBody2D

@export var max_speed: float
@export var acceleration: float
@export var braking: float
@export var jump_speed: float
@export var gravity: float
@export var walljump_pushback: float


var move_input: float

func _physics_process(delta: float) -> void:
	move_input = Input.get_axis("move_left", "move_right")
	
	# Horizontal
	if(move_input != 0.0):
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
	else:
		velocity.y += gravity*delta
		
	# Debug stuff
	if(is_on_wall_only()):
		modulate = Color.RED
	else:
		modulate = Color.WHITE

	move_and_slide()
