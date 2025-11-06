extends CharacterBody2D
var input
@export var speed = 100.0
@export var gravity = 20

#Variable pour le saut
var jump_count = 0 
@export var max_jump = 2 
@export var jump_force = 500

# Machine stat
var current_state = player_states.MOVE
enum player_states {MOVE, SWORD, DEAD}

func _ready():
	pass


func _physics_process(delta):
	match current_state: 
		player_states.MOVE: 
			movement(delta)
		player_states.SWORD: 
			sword(delta)


func movement(delta):
	input = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	if input != 0: 
		if input > 0: 
			velocity.x += speed * delta 
			velocity.x = clamp(speed, 100.0, speed)
			$Sprite2D.scale.x = 1
			$AnimationPlayer.play("test")

		if input < 0: 
			velocity.x -= speed * delta 
			velocity.x = clamp(-speed, 100.0, -speed)
			$Sprite2D.scale.x = -1
			$AnimationPlayer.play("test")

 
	if input == 0: 
		velocity.x = 0
		$AnimationPlayer.play("RESET")
		
# Code pour le saut 
	if is_on_floor(): 
		jump_count = 0

	if !is_on_floor():
		if velocity.y < 0 : 
			$AnimationPlayer.play("RESET")
		if velocity.y > 0 :
			$AnimationPlayer.play("RESET")
	
	if Input.is_action_pressed("ui_accept") && is_on_floor() && jump_count < max_jump: 
		jump_count += 1 
		velocity.y -= jump_force 
		velocity.x = input 
		
	if !is_on_floor() && Input.is_action_just_pressed("ui_accept") && jump_count < max_jump: 
		jump_count += 1 
		velocity.y -= jump_force * 1.1
		velocity.x = input 
		
	if !is_on_floor()&& Input.is_action_just_released("ui_accept") && jump_count < max_jump: 
		velocity.y = gravity
		velocity.x = input
	
	if Input.is_action_just_pressed("ui_sword"): 
		current_state = player_states.SWORD
	move_and_slide()
	gravity_force()
	
	
func gravity_force():
	velocity.y += gravity  


func sword(delta):
	$AnimationPlayer.play("RESET")
	input_movement(delta)


func input_movement(delta):
	input = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	if input != 0: 
		if input > 0: 
			velocity.x += speed * delta 
			velocity.x = clamp(speed, 100.0, speed)
			$Sprite2D.scale.x = 1

		if input < 0: 
			velocity.x -= speed * delta 
			velocity.x = clamp(-speed, 100.0, -speed)
			$Sprite2D.scale.x = -1
	if input == 0: 
		velocity.x = 0
	move_and_slide()
	gravity_force()
		
func reset_states(): 
	current_state = player_states.MOVE 
	
	
