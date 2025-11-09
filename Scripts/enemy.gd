extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var target = get_node("/root/Game/Player")
var speed=20
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var direction = (target.position-position).normalized()
	velocity = direction * speed
	
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			sprite.play("WalkRight")
		else:
			sprite.play("WalkLeft")
	else:
		if direction.y > 0:
			sprite.play("WalkDown")
		else:
			sprite.play("WalkUp")

	move_and_slide()
