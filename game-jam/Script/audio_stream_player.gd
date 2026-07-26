extends AudioStreamPlayer

# Smoothly switch to a new track
func play_music(new_stream: AudioStream, fade_duration: float = 1.0) -> void:
	# Don't restart if the exact same track is already playing
	if stream == new_stream and playing:
		return

	# If music is playing, fade it out first
	if playing and fade_duration > 0.0:
		var tween = create_tween()
		tween.tween_property(self, "volume_db", -80.0, fade_duration)
		await tween.finished

	# Swap stream and play
	stream = new_stream
	volume_db = 0.0 # Or your preferred default volume
	
	if new_stream:
		play()
	else:
		stop()

# Helper to stop music with a fade out
func set_volume(level: float):
	var bus_idx = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(bus_idx, linear_to_db(level))
func stop_music(fade_duration: float = 1.0) -> void:
	if playing and fade_duration > 0.0:
		var tween = create_tween()
		tween.tween_property(self, "volume_db", -80.0, fade_duration)
		await tween.finished
		stop()
		stream = null
	else:
		stop()
		stream = null
