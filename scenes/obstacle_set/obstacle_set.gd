extends Node2D

@export var speed := 200.0
@export var distance := 125.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$UpperBroom.position.y -= distance
	$LowerBroom.position.y += distance
	$ScoreArea2D/CollisionShape2D.shape.size.y = distance * 2
	
func _physics_process(delta: float) -> void:
	position.x -= speed * delta
	if position.x < -300:
		queue_free()

func _on_score_area_2d_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		body.add_score()
