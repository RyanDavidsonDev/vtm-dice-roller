

class_name TrueRandom extends Node

#[ext_resource type="Script" path="res://addons/awaitable_http_request/awaitable_http_request.gd" id="1_b05hb"]
@onready var http: AwaitableHTTPRequest = $AwaitableHTTPRequest

#@export var http:AwaitableHTTPRequest
#$AwaitableHTTPRequest
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#$HTTPRequest.request_completed.connect(_on_request_completed)
	#$HTTPRequest.request("https://www.random.org/integers/?num=2&min=1&max=2&col=1&base=10&format=plain&rnd=new")
	#$HTTPRequest.request("https://api.github.com/repos/godotengine/godot/releases/latest")
	
	
	#var i :int = await generate_int(1,2)
	pass # Replace with function body.


func generate_ints(min:int, max: int, num:int = 1) -> Array[int]:
	print(str("attempting to generate ", num, " ints between", min," and ", max ))
	
	assert(num>=1, "number of results must be greater than or equal to 1")
	assert(min<max, "the minimum must be less than (not inclusive) of the maximum")
	
	var ret_arr : Array[int] = []
	var url: String =str("https://www.random.org/integers/?num=",num,"&min=",min,"&max=",max,"&col=1&base=10&format=plain&rnd=new")
	print("1")
	#$HTTPRequest.request_completed.connect(_on_request_completed)
	
	var resp :HTTPResult = await http.async_request(url)
	if(resp.success() and resp.status_ok()):
		print(resp.status)
		var byte_array :PackedByteArray = resp.bytes
		for item in byte_array:
			if item < 11:
				continue
			var true_value = String.chr(item)
			print(str("itemy: ", true_value ))
			ret_arr.append(true_value.to_int())
	else :
		var error_message: String = "Issue with response "
		if(not resp.success()):
			error_message +="success false "
		else: if (not resp.status_ok()):
			error_message += "status not ok "
		else :
			error_message += "unknown issue "
		error_message += str("code: ", resp.status )
		print("ERROR: ", error_message)
		push_error(str)
		
		#print(resp.body_as_string())
	
	print()
	print("1")
	
	return ret_arr
	

func _on_request_completed(result, response_code, headers, body) -> Array[int]:
	print(body)
	print(body.get_string_from_utf8())
	return [1]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
