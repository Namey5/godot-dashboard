class_name SettingsTab
extends ScrollContainer


@export var version_label: RichTextLabel
@export var install_path: PathSelector
@export var temp_path: PathSelector
@export var exit_on_launch: CheckButton
@export var reset_button: Button
@export var save_button: Button


func _ready() -> void:
	version_label.text = version_label.text.format({
		"name": ProjectSettings.get_setting("application/config/name"),
		"version": ProjectSettings.get_setting("application/config/version"),
	})
	Config.load_config()
	reset()


func restore_defaults() -> void:
	Config.reset_config()
	reset()


func reset() -> void:
	install_path.path = Config.install_dir
	temp_path.path = Config.temp_dir
	exit_on_launch.button_pressed = Config.exit_on_launch


func save() -> void:
	if install_path.path.is_empty() or ( \
			not DirAccess.dir_exists_absolute(temp_path.path) \
			and DirAccess.make_dir_recursive_absolute(temp_path.path) != OK):
		install_path.path = Config.install_dir
	else:
		Config.install_dir = install_path.path

	if temp_path.path.is_empty() or ( \
			not DirAccess.dir_exists_absolute(temp_path.path) \
			and DirAccess.make_dir_recursive_absolute(temp_path.path) != OK):
		temp_path.path = Config.temp_dir
	else:
		Config.temp_dir = temp_path.path

	Config.exit_on_launch = exit_on_launch.button_pressed

	var err := Config.save_config()
	if err != OK:
		push_error("Failed to save config: ", err)
		Interface.instance.show_error()


func _open_url(meta: Variant) -> void:
	OS.shell_open(str(meta))
