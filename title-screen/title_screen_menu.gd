extends Control

signal selection_entered(selection)
signal selection_exited(selection)

func _ready() -> void:
	$MarginContainer/VBoxContainer/Start.grab_focus()


func _on_start_focus_entered() -> void:
	selection_entered.emit("start")

func _on_start_focus_exited() -> void:
	selection_exited.emit("start")

func _on_options_focus_entered() -> void:
	selection_entered.emit("options")

func _on_options_focus_exited() -> void:
	selection_exited.emit("options")

func _on_quit_focus_entered() -> void:
	selection_entered.emit("quit")

func _on_quit_focus_exited() -> void:
	selection_exited.emit("quit")
