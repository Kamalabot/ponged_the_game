extends Node2D

var player_score: int = 0
var ai_score: int = 0

@onready var ai_label: Label = %AiScore
@onready var player_label: Label = %Playerscore
@onready var ball: CharacterBody2D = %ball

func _on_left_goal_body_entered(body):
	if body == ball:
		ai_score += 1
		ai_label.text = str(ai_score)
		reset_ball()

func _on_right_goal_body_entered(body):
	if body == ball:
		player_score += 1
		player_label.text = str(player_score)
		reset_ball()

func reset_ball():
	ball.position = Vector2(576, 324)
	ball.direction = Vector2([-1, 1][randi() % 2], randf_range(-0.5, 0.5)).normalized()
	ball.speed = ball.initial_speed
