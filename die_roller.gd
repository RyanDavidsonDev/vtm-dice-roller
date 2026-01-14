extends Node

@export var TotalDice: int
@export var HungerLevel: int
@onready var true_random: TrueRandom = $TrueRandom

var num_succ : int = 0
var prev_crit = []

var critical: bool = false
var messy_critical: bool = false
var bestial_failure: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var results = await roll_dice()
	print("The rolls are: ")
	print(results)
	
	calc_results(results)
	
	print()
	print("------------")
	print(str("you got ", num_succ, " successes"))
	if(messy_critical):
		print("this includes a MESSY critical")
	else: if(critical):
		print("this includes a critical")
		
	if(bestial_failure):
		print("this includes a BESTIAL FAILURE")
	
	pass # Replace with function body.

func roll_dice() -> Array[int]:
	print("-- rolling dice -- ")
	print(str("total number of dice is: ", TotalDice, " with ", HungerLevel, " hunger dice "))
	print()
	
	var results:Array[int] = await true_random.generate_ints(0, 9, TotalDice)
	return results

func calc_results(results:Array[int]):
	
	for i in results.size():
		var val : int = results[i]
		var isHungerDie: bool = i<= HungerLevel
		
		match val:
			0:
				print("crit")
				if prev_crit == [] : 
					print("first crit")
					prev_crit = [val, isHungerDie]
					num_succ +=1
				else:
					print("second crit")
					if prev_crit[1]: messy_critical = true # if we got a critical from a hunger die
					prev_crit = []
					num_succ +=3
			1:
				if isHungerDie: 
					print("bestial failure")
					bestial_failure = true
			_ when val <= 5 and val >= 0:
				print("one failure")
			_ when val > 5 and val <=9:
				print("one (normal) success")
				num_succ +=1
			_:
				print(str("ERROR: received a value outside of the expected parameters, value is ", val))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
