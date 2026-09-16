extends Area2D

signal pool_free

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	pool_free.emit()
