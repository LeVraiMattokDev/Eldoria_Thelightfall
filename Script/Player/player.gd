extends CharacterBody2D
var input
@export var speed = 100.0
@export var gravity = 20

#Variable pour le saut
var jump_count = 0 
@export var max_jump = 2 
@export var jump_force = 500

# Walljump
@onready var wall = $wall_ray

# Machine stat
var current_state = player_states.MOVE
enum player_states {MOVE, SWORD, DEAD, DASH}


func _ready():
	$sword/sword_collider.disabled = true


func _physics_process(delta):
	if player_data.life <= 0: 
		current_state = player_states.DEAD

	
	match current_state: 
		player_states.MOVE: 
			movement(delta)
		player_states.SWORD: 
			sword(delta)
		player_states.DEAD:
			dead()
		player_states.DASH:
			pass


func movement(delta):
	input = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	if input != 0: 
		if input > 0: 
			velocity.x += speed * delta 
			velocity.x = clamp(speed, 100.0, speed)
			$Sprite2D.scale.x = 1
			$wall_ray.scale.x = 1
			$anima.play("Walk")
			$sword.position.x = 19 
		if input < 0: 
			velocity.x -= speed * delta 
			velocity.x = clamp(-speed, 100.0, -speed)
			$Sprite2D.scale.x = -1
			$wall_ray.scale.x = -1
			$anima.play("Walk")
			$sword.position.x = -19
 
	if input == 0: 
		velocity.x = 0
		$anima.play("Idle")
		
# Code pour le saut 
	if is_on_floor(): 
		jump_count = 0

	if !is_on_floor():
		if velocity.y < 0 : 
			$anima.play("Jump")
		if velocity.y > 0 :
			$anima.play("FAll")
	
	
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor() and jump_count < max_jump:
			# Saut depuis le sol
			jump_count += 1
			velocity.y = -jump_force
		elif !is_on_floor():
			# Saut en l'air (Wall jump ou double saut)
			# On donne la priorité au wall jump
			if wall_collider():
				
				# La direction du sprite est plus fiable pour déterminer de quel côté est le mur
				if $Sprite2D.scale.x > 0: # Le joueur regarde à droite, le mur est à droite
					velocity = Vector2(-800, -350) # On le pousse à gauche
				else: # Le joueur regarde à gauche, le mur est à gauche
					velocity = Vector2(800, -350) # On le pousse à droite
			# Sinon, on tente un double saut
			elif jump_count < max_jump and player_data.have_dj == true:
				jump_count += 1
				velocity.y = -jump_force * 1.1

	# Permet d'avoir des sauts de hauteur variable si on relâche le bouton
	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y = 0

			
	if Input.is_action_just_pressed("ui_sword"): 
		current_state = player_states.SWORD
		
	if Input.is_action_just_pressed("ui_input_dash"): 
		current_state = player_states.DASH
	
	
	move_and_slide()
	gravity_force()
	

	
func gravity_force():
	# Si le joueur a débloqué le walljump, on applique un effet de glissade au mur.
	if player_data.have_walljump and wall_collider() and !is_on_floor() and velocity.y > 0:
		velocity.y += gravity * 0.3 # Gravité réduite pour la glissade
	else:
		velocity.y += gravity # Gravité normale dans tous les autres cas

func sword(delta):
	$anima.play("Sword")
	input_movement(delta)
	
func dead():
	$anima.play("Dead")
	velocity.x = 0
	gravity_force()
	move_and_slide()
	await $anima.animation_finished
	player_data.life = 4
	player_data.coins = 0 
	player_data.have_dj = false
	if get_tree():
		get_tree().reload_current_scene()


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
	
func wall_collider():
	return wall.is_colliding()
		
func reset_states(): 
	current_state = player_states.MOVE 
	
	
