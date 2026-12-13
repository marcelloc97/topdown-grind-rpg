class_name Utils_Editor

## Return a Inspector property dictionary already constructed with the given data.[br]
## [br]
## The param [code]name[/code] set the property's name (must sync with a variable name).[br][br]
## The param [code]type[/code] set the property's type, eg. [code]TYPE_STRING[/code],
## this is important to make sure you're not storing wrong data in wrong place.[br][br]
## The [code]usage[/code] param sets a flag that specify what type the property is in inspector.[br][br]
## The [code]hint[/code] specify a type field for inspector.[br][br]
## The [code]hint_string[/code] is used to show that type in [code]hint[/code] in inspector.
static func create_property(name: String, type: Variant.Type, usage: PropertyUsageFlags = PROPERTY_USAGE_DEFAULT, hint: PropertyHint = PROPERTY_HINT_NONE, hint_string: String = "") -> Dictionary:
	return {
		"name": name,
		"type": type,
		"usage": usage,
		"hint": hint,
		"hint_string": hint_string
	}
