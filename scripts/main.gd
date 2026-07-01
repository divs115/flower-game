extends Node

@export var flower_scene : PackedScene = preload("res://scenes/flower.tscn")
@onready var player = $player

const pink_flower = preload("res://assets/pink_flower.png")
const yellow_flower = preload("res://assets/yellow_flower.png")
const red_flower = preload("res://assets/red_flower.png")

const WIDTH = 2388
const HEIGHT = 1668
const NUM_FLOWERS = 200

var flowers = []
var flower_types = [pink_flower, yellow_flower, red_flower]


func _ready():
	make_flowers()
	#pass

func make_flowers():
	for id in range(0, NUM_FLOWERS):
		var flower = flower_scene.instantiate()
		var idx = randi_range(0, flower_types.size()-1)
		
		flower.setup(id)
		flower.get_node("Sprite2D").texture = flower_types[idx]
		flower.position = Vector2(randi() % WIDTH, randi() % HEIGHT)
		
		#flower.body_entered.connect(player._in_flower_area.bind(id)) 
		#flower.body_exited.connect(player._not_in_flower_area.bind(id))
		
		flowers.append([id, flower])
		add_child(flower)

func _process(delta):
	pass

func _on_player_pick_flower(id):
	for i in range(0, flowers.size()):
		if flowers[i][0] == id:
			flowers[i][1].queue_free()
			flowers.remove_at(i)
			break
	print("You picked a flower!", id)
