extends Node

var _score := 0

@export_category("Exports")
@export var obstacle_scene: PackedScene
@export var cat_scene: PackedScene

@export_category("Obstacle timer")
@export var obstacle_timer_minimum := 1.75
@export var obstacle_timer_maximum := 2.25

@export_category("Audio")
@export var audio_pitch_on_higher_score := 0.025

func _spawn_obstacle_set() -> void:
	var obstacle_set := obstacle_scene.instantiate()
	var spawn_location = $ObstaclePath/ObstacleSpawnLocation
	spawn_location.progress_ratio = randf()
	obstacle_set.position = spawn_location.position
	add_child(obstacle_set)

func _on_obstacle_timer_timeout() -> void:
	_spawn_obstacle_set()
	$ObstacleTimer.wait_time = randf_range(obstacle_timer_minimum, obstacle_timer_maximum)

func _on_cat_player_collided() -> void:
	$ObstacleTimer.stop()
	_score = 0
	get_tree().call_group("obstacle_sets", "set_physics_process", false)
	$HUD.end_game()

func _on_hud_game_started() -> void:
	$Cat.start($SpawnPosition.position)
	$HUD.set_score(0)
	get_tree().call_group("obstacle_sets", "queue_free")
	$ObstacleTimer.start()
	$AnimationPlayer.stop()

func _on_cat_score_added() -> void:
	_score += 1
	$HUD.set_score(_score)
	var pitch_scale = 0.9 + (max(_score, 1) * audio_pitch_on_higher_score)
	$ScoreAudioPlayer.pitch_scale = pitch_scale
	$ScoreAudioPlayer.play()
