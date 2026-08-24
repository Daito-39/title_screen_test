extends Node3D

@export var StartLight := SpotLight3D
@export var OpsLight := SpotLight3D
@export var QuitLight := SpotLight3D

func _on_control_selection_entered(selection: String) -> void:
	var anim = $AnimationPlayer
	if selection == "start":
		$CameraPositions/StartPos/Camera3D.make_current()
		StartLight.visible = true
		anim.play("start_jump")
	elif selection == "options":
		$CameraPositions/OptionPos/Camera3D.make_current()
		OpsLight.visible = true
		anim.play("option_spin")
	elif selection == "quit":
		$CameraPositions/QuitPos/Camera3D.make_current()
		QuitLight.visible = true
		anim.play("quit_door")

func _on_control_selection_exited(selection: Variant) -> void:
	var anim = $AnimationPlayer
	anim.stop()
	if selection == "start":
		StartLight.visible = false
	elif selection == "options":
		OpsLight.visible = false
	elif selection == "quit":
		QuitLight.visible = false
