extends Node

var score = 0

@onready var score_label: Label = $scorelabel
@onready var coins: Node = $"../coins"


var total_coins = 0

func _ready():
	total_coins = coins.get_child_count()

func add_point():
	score += 1
	
	if score >= total_coins:
		score_label.text = "Wow! You collected all " + str(score) + " coins!"
	else:
		score_label.text = "You collected " + str(score) + " coins!"
