extends Node2D

var focusT = 0

func _ready() -> void:
	pass

func _process(delta):
	if ServerData.arrays:
		$Conection.hide()
	else:
		if int(randf_range(1,3))%2 == 0:
			$Conection.hide()
		else:
			$Conection.show()
		
	if ServerData.getBlink():
		$ColorRect2.hide()
		
	if ServerData.getFocus():
		focusT += delta * 30
		if focusT > 1:
			$Bar/Think.play()
			focusT = 0
		
		if $Bar/fullBar.scale.x < 1:
			$Bar/fullBar.scale.x += delta
		else:
			$Bar/fullBar.scale.x = 0
		
	else:
		$Bar/fullBar.scale.x = 0
		
func _on_button_button_down():
	ServerData.setAttention($LineEdit.text)
	ServerData.setMeditation($LineEdit2.text)
	ServerData.in_game = true #TODO IMPORTANTE NICOLLAS
	get_tree().change_scene_to_file("res://brain_pack/filler_nodes/filler_game.tscn") #TODO COLOCAR CAMINHO DO JOGO
	
func _on_config_button_pressed() -> void:
	#$Config_button.disabled = false
	if !$Config_button/Config.visible:
		$Config_button.disabled = true
	else:
		$Config_button.disabled = false
	$Config_button/Config.visible = !$Config_button/Config.visible
	$Config_button/Config/AudioStreamPlayer2D.stop()
	pass # Replace with function body.


func _on_playaudio_pressed() -> void:
	pass # Replace with function body.


func _on_grass_type_pressed(extra_arg_0: bool) -> void:
	ServerData.alternative_gameover_sfx = extra_arg_0
	#$Config_button/Config/AudioStreamPlayer2D.stream = load(ServerData.current_grass_sound)
	#$Config_button/Config/AudioStreamPlayer2D.play()
	pass # Replace with function body.
