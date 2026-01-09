class_name Cat extends CharacterBody2D

signal player_collided
signal score_added

var _gravity := 15
var _can_move := false

@export var jump_force := 550

func _process(_delta: float) -> void:
	if position.y > 1500:
		call_deferred("set_physics_process", false)
	
func _physics_process(_delta: float) -> void:
	velocity.y += _gravity
	handle_jump()
	move_and_slide()
	
func handle_jump() -> void:
	if not Input.is_action_just_pressed("jump") or position.y <= 200 or not _can_move:
		return
		
	velocity.y = -jump_force
	var audio := AudioStreamPlayer.new()
	add_child(audio)
	audio.stream = load("res://assets/sounds/jump.ogg")
	audio.pitch_scale = randf_range(0.9, 1.1)
	audio.play()
	await audio.finished
	audio.queue_free()
	
func start(new_position: Vector2) -> void:
	_can_move = true
	position = new_position
	velocity.y = 0
	$CollisionShape2D.set_deferred("disabled", false)
	call_deferred("set_physics_process", true)

func die() -> void:
	# Death logic
	player_collided.emit()
	_can_move = false
	$AudioStreamPlayer.pitch_scale = randf_range(0.9, 1.1)
	$AudioStreamPlayer.play()
	
	# Death animation logic
	call_deferred("set_physics_process", false)
	$CollisionShape2D.set_deferred("disabled", true)
	await get_tree().create_timer(1).timeout
	call_deferred("set_physics_process", true)
	
func add_score() -> void:
	score_added.emit()
