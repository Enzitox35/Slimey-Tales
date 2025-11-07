extends KinematicBody2D

var gravity = 10
var speed = 2
var velocity = Vector2(0,0)

func _ready():
	$AnimationPlayer.play("Walk")
	
func _process(delta):
	move_character()

func move_character():
			
		velocity.y +=gravity
		velocity.x = -speed
		
		velocity = move_and_slide(velocity,Vector2.UP)
		

func _on_Area2D_body_entered(body):
	if body.get_name() == "Player":
		body._loseLife()
		pass 

