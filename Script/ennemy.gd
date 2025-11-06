extends CharacterBody2D

@export var speed: float = 80
var player: Node2D = null

func _physics_process(delta):
	if player:
		# suit le joueur
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		$anim.play("walk")  # ton anim de marche
	else:
		velocity = Vector2.ZERO
		$anim.play("RESET")  # anim d’attente




func _on_area_2d_body_entered(body):
	if body.is_in_group("player"): # important que ton joueur ait le groupe "player"
		player = body
		player_data.life -= 1
