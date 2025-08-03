extends CharacterBody2D

@export var speed: float = 100.0
var ball: CharacterBody2D

func _ready():
	ball = get_parent().get_node("ball")

func _physics_process(delta):
	if ball:
		var ball_y = ball.global_position.y
		var paddle_y = global_position.y
		
		if ball_y < paddle_y - 10:
			velocity.y = -speed
		elif ball_y > paddle_y + 10:
			velocity.y = speed
		else:
			velocity.y = 0
	
	move_and_slide()
