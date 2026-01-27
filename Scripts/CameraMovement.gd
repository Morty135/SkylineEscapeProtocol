extends Camera2D

var Player

func _ready() -> void:
	Player = get_tree().current_scene.get_node("Player")

func _physics_process(delta: float) -> void:
	var target = global_position.lerp(Player.global_position, 0.2)
	global_position = target.round()
