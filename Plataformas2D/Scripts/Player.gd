extends KinematicBody2D
 
const moveSpeed = 40
const maxSpeed = 80
const jumpHeigth = -360
const UP = Vector2(0, -1)
const gravity = 40
 
onready var sprite = $Sprite
onready var animationPlayer = $AnimationPlayer
 
var motion = Vector2()
 
func _physics_process(delta):
	# apply gravity to the player
	motion.y += gravity
	var friction = false
 
	if Input.is_action_pressed("ui_right"):
		sprite.flip_h = true
		animationPlayer.play("Walk")
		motion.x = min(motion.x + moveSpeed, maxSpeed)
	elif Input.is_action_pressed("ui_left"):
		animationPlayer.play("Walk")
		sprite.flip_h = false
		motion.x = max(motion.x - moveSpeed, -maxSpeed)
	else:
		animationPlayer.play("Idle")
		friction = true
 
	if is_on_floor():
 
		if Input.is_action_just_pressed("ui_accept"):
			motion.y = jumpHeigth
		if friction == true:
			motion.x = lerp(motion.x, 0, 0.5)
	else:
		if friction == true:
			motion.x = lerp(motion.x, 0, 0.01)
 
	motion = move_and_slide(motion, UP)
	
##Colección de monedas	
func add_Coin():
	
	var canvasLayer = get_tree().get_root().find_node("CanvasLayer",true,false)
		
	canvasLayer.handleCoinCollected()

func _loseLife():
	print("Nos hemos pinchado, perdemos vida o reiniciamos el nivel")
	get_tree().reload_current_scene()

##Daño de pinchos
func _on_Spikes_body_entered(body):
	if body.get_name() == "Player":
		print("Nos hemos pinchado")
		get_tree().reload_current_scene()

