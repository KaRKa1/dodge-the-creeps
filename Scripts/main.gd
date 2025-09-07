extends Node

@export var mob_scene: PackedScene
var score

func new_game():
	#get_tree().call_group("mobs", "queue_free")
	clean_leftover_mobs()
	
	score = 0
	
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$Music.play()

func clean_leftover_mobs():
	var leftover_mobs = get_tree().get_nodes_in_group("mobs").duplicate()
	
	print(str(leftover_mobs.size()) + " mob cleaned up.")
	
	for mob in leftover_mobs:
		mob.queue_free()

func game_over():
	$HUD.show_game_over()
	
	$ScoreTimer.stop()
	$MobTimer.stop()
	$Music.stop()
	$DeathSound.play()

func _on_mob_timer_timeout():
	var mob = mob_scene.instantiate()
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	mob.position = mob_spawn_location.position
	
	var direction = mob_spawn_location.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	
	add_child(mob)

func _on_score_timer_timeout():
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout():
	$ScoreTimer.start()
	$MobTimer.start()
