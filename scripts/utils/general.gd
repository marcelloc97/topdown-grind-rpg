class_name Utils_General

## Return a Dictionary from any Array given to the function.[br]
## [br]
## The param [code]array[/code] is the array to be converted.[br]
## The param [code][/code] is the positioned keys to be set for the resulting [code]Dictionary[/code].
static func arr_to_dict(array: Array[Variant], keys: Array[StringName]) -> Dictionary:
	var new_dict: Dictionary = {}

	for index in array:
		new_dict.assign({ keys[index]: array[index] })
	
	return new_dict


## Generate a new random string based on RNG.
static func generate_random_string(max_chars: int = 12):
	var string = ""
	var chars = _get_chars()
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	
	for _i in range(max_chars):
		string += chars[rng.randi_range(0, chars.size() - 1)]
	
	return StringName(string)


## Get all acceptable ASCII characters.
static func _get_chars() -> Array[String]:
	var ascii_array: Array[String] = []
	var excluded := [32, 34, 39, 60, 61, 62, 91, 92, 93, 96, 123, 124, 125, 126, 40, 41]
	# espaço, aspas, < = >, colchetes, barra, chaves, crase, til, parênteses
	for i in range(33, 127):
		if i not in excluded:
			ascii_array.append(char(i))
	
	return ascii_array