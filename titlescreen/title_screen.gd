extends Node2D

func _on_find_all_pressed() -> void:
	SceneSwitcher.change_scene("res://find_all/find_all.tscn", { "targetcount" : 5 })

func _on_time_trial_pressed() -> void:
	pass # Replace with function body.


func _on_settings_pressed() -> void:
	pass # Replace with function body.


func _on_test_capitals_pressed() -> void:
	SceneSwitcher.change_scene("res://testlocations/test_locations.tscn", { "targetcount" : 5 })


func _on_exit_pressed() -> void:
	get_tree().quit(0)
