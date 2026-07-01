extends Area2D

var id

# Called when the node enters the scene tree for the first time.
func _ready():
	$textbox.hide()

func setup(id):
	id = id

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_body_entered(body, id):
	$textbox.show()

func _on_body_exited(body, id):
	$textbox.hide()
	

