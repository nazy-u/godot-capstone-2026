extends Node2D

signal levelup

func _ready() -> void:
	var enemy_array = get_tree().get_nodes_in_group("enemies")  # Array capitalized
	for i in enemy_array:
		i.died.connect(experience_gained)
	var player = get_tree().get_first_node_in_group("player")
	levelup.connect(player.calculate_stats)
func experience_gained(exp_gain: int) -> void:
	if PlayerData.level == LevelData.MAX_LEVEL:
		return
	var new_experience: int = PlayerData.experience + exp_gain
	if new_experience >= LevelData.LEVEL_THRESHOLDS[PlayerData.level - 1]:
		level_up(new_experience)
	else:
		PlayerData.experience = new_experience

func level_up(new_experience: int) -> void:  # lowercase to match call site
	print("yay, i got more powerful")
	new_experience -= LevelData.LEVEL_THRESHOLDS[PlayerData.level - 1]
	PlayerData.level += 1
	PlayerData.experience = new_experience

	# Handle chain level-ups and guard against exceeding MAX_LEVEL
	if PlayerData.level < LevelData.MAX_LEVEL \
	and new_experience >= LevelData.LEVEL_THRESHOLDS[PlayerData.level - 1]:
		level_up(new_experience)
	levelup.emit()
