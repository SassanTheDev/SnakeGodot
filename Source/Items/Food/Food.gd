extends Area2D

signal snake_entered
var rng = RandomNumberGenerator.new()

func setPosition():
	position = Vector2(rng.randi_range(1, 37) * 50 +10, rng.randi_range(1, 20) * 50 + 15)

func _ready() -> void:
	setPosition()

func onSnakeEntered(_area: Area2D) -> void:
	setPosition()
	emit_signal("snake_entered")
