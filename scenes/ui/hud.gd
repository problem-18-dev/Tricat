extends CanvasLayer

@export var game_over_time := 3.0

signal game_started

func end_game(message: String = "Game Over") -> void:
	show_message(message)
	await get_tree().create_timer(game_over_time).timeout
	$Score.hide()
	$ButtonContainer.show()
	$Instructions.show()
	$Title.show()

func set_score(score: int) -> void:
	$Score.text = str(score)
	
func show_message(message: String) -> void:
	$Message.text = message
	await get_tree().create_timer(game_over_time).timeout
	$Message.text = ""

func _on_start_button_pressed() -> void:
	$Score.show()
	set_score(0)
	$ButtonContainer.hide()
	$Instructions.hide()
	$Title.hide()
	game_started.emit()

func _on_exit_button_pressed() -> void:
	get_tree().quit()
