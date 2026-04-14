extends Area2D

@export var team: int = GameState.ENEMY_TEAM
@export var max_hp: int = 500
var hp: int

@onready var entry_zone: Area2D = $EntryZone

func _ready() -> void:
	hp = max_hp
	entry_zone.body_entered.connect(_on_entry_zone_body_entered)

func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		die()

func die() -> void:
	queue_free()

func _on_entry_zone_body_entered(body: Node) -> void:
	if body.get("team") != null:
		if body.team != team:
			var level_container = get_tree().root.get_node("World/LevelContainer")
			for child in level_container.get_children():
				child.queue_free()
			var interior = load("res://scenes/CastleInterior.tscn").instantiate()
			level_container.add_child(interior)
