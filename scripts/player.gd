extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -400.0

@export var in_flower_area = false
var flower_id
signal pick_flower

func _physics_process(delta):
	if Input.is_action_just_pressed("e") and in_flower_area:
		pick_flower.emit(flower_id)
		
	var direction = Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")
	)
	velocity = direction * SPEED
	
	move_and_slide()

func _in_flower_area(body, id):
	print("in_flower_area")
	in_flower_area = true
	flower_id = id

func _not_in_flower_area(body, id):
	print("not_in_flower_area")
	in_flower_area = false
	flower_id = id
