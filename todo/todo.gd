extends Node2D

enum TODOS {
	NIGHT_TIME,
	PHONE_AWAY,
	WATER,
	NETWORK
}

var done: Array[TODOS] = []

@export var todo_items: Dictionary[TODOS, Node2D]

func _ready() -> void:
	self.visible = false
	GameManager.toggled_todo.connect(on_toggled_todo)
	DayCycle.day_changed.connect(on_day_changed)
	GameManager.water_won.connect(on_water_won)
	GameManager.network_won.connect(on_network_won)
	GameManager.phone_hidden.connect(on_phone_hidden)
	for i in todo_items:
		todo_items[i].visible = false
		(todo_items[i].get_node("TaskCheck") as Sprite2D).visible = false
	
	todo_items[TODOS.NIGHT_TIME].visible = true

func on_toggled_todo() -> void:
	self.visible = !self.visible

func on_day_changed() -> void:
	DayCycle.day_changed.disconnect(on_day_changed)
	done.push_back(TODOS.NIGHT_TIME)
	(todo_items[TODOS.NIGHT_TIME].get_node("TaskTodo") as Sprite2D).visible = false
	(todo_items[TODOS.NIGHT_TIME].get_node("TaskCheck") as Sprite2D).visible = true
	todo_items[TODOS.PHONE_AWAY].visible = true

func on_water_won() -> void:
	done.push_back(TODOS.WATER)
	(todo_items[TODOS.WATER].get_node("TaskTodo") as Sprite2D).visible = false
	(todo_items[TODOS.WATER].get_node("TaskCheck") as Sprite2D).visible = true
	todo_items[TODOS.NETWORK].visible = true

func on_network_won() -> void:
	done.push_back(TODOS.NETWORK)
	(todo_items[TODOS.NETWORK].get_node("TaskTodo") as Sprite2D).visible = false
	(todo_items[TODOS.NETWORK].get_node("TaskCheck") as Sprite2D).visible = true
	GameManager.win()

func on_phone_hidden() -> void:
	done.push_back(TODOS.PHONE_AWAY)
	(todo_items[TODOS.PHONE_AWAY].get_node("TaskTodo") as Sprite2D).visible = false
	(todo_items[TODOS.PHONE_AWAY].get_node("TaskCheck") as Sprite2D).visible = true
	todo_items[TODOS.WATER].visible = true
