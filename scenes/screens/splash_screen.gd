extends CanvasLayer

func _on_splash_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
