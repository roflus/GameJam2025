extends CharacterBody2D
signal hit
@export var speed = 400

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	chooseAnimation(input_direction)
	
func chooseAnimation(direction):
	if direction.x > 0:
		$AnimatedSprite2D.animation = "WalkRight"
	if direction.x < 0:
		$AnimatedSprite2D.animation = "WalkLeft"
	if direction.y > 0:
		$AnimatedSprite2D.animation = "WalkDown"
	if direction.y < 0:
		$AnimatedSprite2D.animation = "WalkUp"
	if direction.is_zero_approx():
		if $AnimatedSprite2D.animation == "WalkRight":
			$AnimatedSprite2D.animation = "IdleRight"
		if $AnimatedSprite2D.animation == "WalkLeft":
			$AnimatedSprite2D.animation = "IdleLeft"
		if $AnimatedSprite2D.animation == "WalkDown":
			$AnimatedSprite2D.animation = "IdleDown"
		if $AnimatedSprite2D.animation == "WalkUp":
			$AnimatedSprite2D.animation = "IdleUp"
	$AnimatedSprite2D.play()

func _physics_process(delta):
	get_input()
	move_and_slide()


#func _on_area_2d_body_entered(body: Node2D) -> void:
	#hide() # Player disappears after being hit.
	#hit.emit()
	## Must be deferred as we can't change physics properties on a physics callback.
	#$Area2D/CollisionShape2D.set_deferred("disabled", true)
	#pass # Replace with function body.
#
#func start(pos):
	#position = pos
	#show()
	#$CollisionShape2D.disabled = false
