extends Node

const EFFECTS := ["attack", "projectile", "impact", "coin", "hurt", "select", "boss", "cast"]
var streams := {}
var players: Array[AudioStreamPlayer] = []
var cooldowns := {}
var music: AudioStreamPlayer
var muted := false

func _ready() -> void:
	for name in EFFECTS:
		streams[name] = load("res://assets/audio/%s.wav" % name)
	for i in range(8):
		var player := AudioStreamPlayer.new()
		player.volume_db = -4.0
		add_child(player)
		players.append(player)
	music = AudioStreamPlayer.new()
	music.volume_db = -5.0
	var loop: AudioStreamWAV = load("res://assets/audio/camp_loop.wav").duplicate()
	loop.loop_mode = AudioStreamWAV.LOOP_FORWARD
	loop.loop_begin = 0
	loop.loop_end = int(loop.get_length() * loop.mix_rate)
	music.stream = loop
	add_child(music)
	music.play()

func play_effect(name: String, cooldown := 0.1) -> void:
	if muted or not streams.has(name): return
	var now := Time.get_ticks_msec()
	if now < int(cooldowns.get(name, 0)): return
	cooldowns[name] = now + int(cooldown * 1000)
	for player in players:
		if not player.playing:
			player.stream = streams[name]
			player.play()
			return

func toggle_mute() -> bool:
	muted = not muted
	music.stream_paused = muted
	if muted:
		for player in players: player.stop()
	return muted

func _exit_tree() -> void:
	if music:
		music.stop()
		music.stream = null
	for player in players:
		player.stop()
		player.stream = null
	streams.clear()
