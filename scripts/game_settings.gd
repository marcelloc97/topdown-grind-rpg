class_name GameSettings


static func get_volume(bus_name: String) -> float:
	var bus_id = AudioServer.get_bus_index(bus_name) as int
	return db_to_linear(AudioServer.get_bus_volume_db(bus_id))


static func save_settings(exists: bool = true):
	if exists:
		var config = ConfigFile.new()
		
		config.set_value("Video", "WindowSize", Vector2(DisplayServer.window_get_size()))
		config.set_value("Video", "WindowPosition", Vector2(DisplayServer.window_get_position()))
		config.set_value("Video", "WindowMode", DisplayServer.window_get_mode())
		config.set_value(
			"Video", "VSync",
			true if DisplayServer.window_get_vsync_mode() == DisplayServer.VSYNC_ENABLED else false
		)
		
		config.set_value("Audio", "Master", get_volume("Master"))
		config.set_value("Audio", "BGM", get_volume("BGM"))
		config.set_value("Audio", "SFX", get_volume("SFX"))
		config.set_value("Audio", "UI", get_volume("UI"))
		
		config.save(Consts.CONFIG_FILE_PATH)
	else:
		var file = FileAccess.open(Consts.CONFIG_FILE_PATH, FileAccess.WRITE)
		file.store_string(Consts.CONFIG_MODEL)
		file.close()

static func load_settings():
	var stored_data = {}
	var config = ConfigFile.new()
	var success = config.load(Consts.CONFIG_FILE_PATH)
	
	if success == OK:
		for section in config.get_sections():
			stored_data[section] = {}
			
			if section == "Video":
				for key in ["WindowSize", "WindowPosition", "WindowMode", "VSync"]:
					var value = config.get_value(section, key)
					stored_data[section][key] = value
			elif section == "Audio":
				for key in ["Master", "BGM", "SFX", "UI"]:
					var value = config.get_value(section, key)
					stored_data[section][key] = value
		
		return stored_data
	else:
		printerr("Error analysing the JSON file or configuration file does not exist")
		save_settings(false)
		return load_settings()
