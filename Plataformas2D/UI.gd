extends CanvasLayer

var coins = 0

func _ready():
	
	
	$CoinsCollectedText.text = String(coins)
	
func handleCoinCollected():
	print ("Coin Collected")
	coins+=1
	$CoinsCollectedText.text = String(coins)

	if coins==3:
		##get_tree().change_scene("res://scenes/World2.tscn")
		get_tree().change_scene("res://scenes/World" + str(int(get_tree().current_scene.name)+1)+".tscn")

