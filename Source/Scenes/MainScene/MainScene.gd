extends Control
var snake
var snake_list =  []
var s_snake_tail_address = "res://Source/Characters/Snake/SnakeTail.tscn"

func _ready() -> void:
	snake = get_node("Snake")
	snake_list.append(snake)
	get_node("Food").connect("snake_entered", Callable(self, "onSnakeEnteredFood"))

func onTimerTimeout() -> void:
	for i in range(snake_list.size() -1, 0, -1):
		snake_list[i].position = snake_list[i-1].position
	snake.position += snake.direction * 50

func onSnakeEnteredFood():
	var scene_packed = load(s_snake_tail_address)
	var scene = scene_packed.instantiate()
	call_deferred("addSnakeTail", scene)
	snake_list.append(scene)

func addSnakeTail(scene):
	get_node("tail").add_child(scene)

func resetTheGame():
	var tails = get_node("tail")
	for tail_reference in tails.get_children():
		tail_reference.queue_free()
	snake_list = []
	snake_list.append(snake)
	snake.position = Vector2(1060.0, 565.0)
	snake.direction = Vector2(1,0)
	

func onWallTopAreaEntered(area: Area2D) -> void:
	if(area.name =="Snake"):
		resetTheGame()


func onWallBotAreaEntered(area: Area2D) -> void:
	if(area.name =="Snake"):
		resetTheGame()


func onWallRightAreaEntered(area: Area2D) -> void:
	if(area.name =="Snake"):
		resetTheGame()

func onWallLeftAreaEntered(area: Area2D) -> void:
	if(area.name =="Snake"):
		resetTheGame()
