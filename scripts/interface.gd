class_name Interface
extends Control


static var instance: Interface

@export var min_window_size := Vector2i(640, 480)
@export var progress_popup: ProgressPopup
@export var accept_dialog: AcceptDialog
@export var confirm_dialog: ConfirmationDialog


func _ready() -> void:
	instance = self
	get_window().min_size = min_window_size
	
	var label := accept_dialog.get_label()
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label = confirm_dialog.get_label()
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER


func show_error(title := "ERROR", message := "An error has occurred.", on_close := Callable()) -> void:
	var callback := func() -> void:
		if on_close.is_valid():
			on_close.call()
		Utils.clear_signal(accept_dialog.confirmed)
		Utils.clear_signal(accept_dialog.canceled)

	accept_dialog.title = title
	accept_dialog.dialog_text = message
	accept_dialog.confirmed.connect(callback, CONNECT_ONE_SHOT)
	accept_dialog.canceled.connect(callback, CONNECT_ONE_SHOT)
	accept_dialog.show()


func show_confirmation(title := "CONFIRM", message := "Are you sure?", on_close := Callable()) -> void:
	var callback := func(confirmed: bool) -> void:
		if on_close.is_valid():
			on_close.call(confirmed)
		Utils.clear_signal(confirm_dialog.confirmed)
		Utils.clear_signal(confirm_dialog.canceled)
	
	confirm_dialog.title = title
	confirm_dialog.dialog_text = message
	confirm_dialog.confirmed.connect(callback.bind(true), CONNECT_ONE_SHOT)
	confirm_dialog.canceled.connect(callback.bind(false), CONNECT_ONE_SHOT)
	confirm_dialog.show()
