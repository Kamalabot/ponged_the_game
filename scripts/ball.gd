extends CharacterBody2D

@export var initial_speed: float = 300.0
var speed: float
var direction: Vector2

func _ready():
	speed = initial_speed
	direction = Vector2([-1, 1][randi() % 2], randf_range(-0.5, 0.5)).normalized()

func _physics_process(delta):
	velocity = direction * speed
	
	var collision = move_and_slide()
	
	if get_slide_collision_count() > 0:
		var collider = get_slide_collision(0).get_collider()
		direction = direction.bounce(get_slide_collision(0).get_normal())
		
		# Increase speed slightly on paddle hit
		if collider.is_in_group("paddles"):
			speed *= 1.05
