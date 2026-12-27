extends Node


const PATH := "user://config.cfg"
const SECTION := "Config"
const DEFAULT_INSTALL_DIR := "user://engines"
static var DEFAULT_TEMP_DIR := "user://temp" if OS.get_temp_dir().is_empty() else "%s/%s" % [
	OS.get_temp_dir(),
	ProjectSettings.get_setting("application/config/name"),
]


var install_dir: String:
	get:
		return _file.get_value(SECTION, "install_dir", DEFAULT_INSTALL_DIR)
	set(value):
		_file.set_value(SECTION, "install_dir", value)

var temp_dir: String:
	get:
		OS.get_temp_dir()
		return _file.get_value(SECTION, "temp_dir", DEFAULT_TEMP_DIR)
	set(value):
		_file.set_value(SECTION, "temp_dir", value)

var exit_on_launch: bool:
	get:
		return _file.get_value(SECTION, "exit_on_launch", true)
	set(value):
		_file.set_value(SECTION, "exit_on_launch", value)

var _file := ConfigFile.new()


func _ready() -> void:
	load_config()


func load_config() -> Error:
	var err := _file.load(PATH)
	return err


func save_config() -> Error:
	return _file.save(PATH)


func reset_config():
	_file.clear()
