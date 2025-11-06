extends Area2D


func _ready():
	$AnimationPlayer.play("idle")

func _on_body_entered(body):
	if body.name == "Player":
		$AnimationPlayer.play("pickup")
		player_data.have_dj = true
		print("Double Jump ? : ", player_data.have_dj)
		await $AnimationPlayer.animation_finished
		queue_free()
