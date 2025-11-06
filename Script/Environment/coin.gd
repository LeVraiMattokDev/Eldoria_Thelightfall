extends Area2D


func _ready():
	$anim.play("Active")

func _on_body_entered(body):
	if body.name == "Player":
		$anim.play("Destroyed")
		player_data.coins += 1
		print("Nombre de coins :", player_data.coins)
		await $anim.animation_finished
		queue_free()
