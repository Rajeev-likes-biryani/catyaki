extends Label
@onready var player: CharacterBody2D = $"../player"


var score = 0

func update_score():

	score += player.points_multiplier
	text = "Score: " +str(score)

func Negative_score():
	score += -2
	text = "Score: " +str(score)

 
