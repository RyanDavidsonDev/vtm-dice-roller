extends Node

@export var TotalDice: int
@export var HungerLevel: int
@onready var true_random: TrueRandom = $TrueRandom

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	roll_dice()
	pass # Replace with function body.

func roll_dice():
	print("-- rolling dice -- ")
	print(str("total number of dice is: ", TotalDice, " with ", HungerLevel, " hunger dice "))
	print()
	
	var result:Array[int] = await true_random.generate_ints(0, 9, TotalDice)
	
	print("result of roll is: ")
	print(result)
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
