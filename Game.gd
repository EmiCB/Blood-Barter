extends Control


# Pre-load scenes (like prefabs)
const HistoryEntry = preload("res://prefabs/HistoryEntry.tscn")
const Response = preload("res://prefabs/Response.tscn")

# Expose custom variables to Inspector
@export var max_history_entries: int = 10
@export_multiline var welcome_message: String = ""
@export_multiline var content_message: String = ""

# Safely initialize objects
@onready var command_processor = $CommandProcessor
@onready var history_rows = $Background/MarginContainer/Rows/GameInfo/ScrollContainer/HistoryRows
@onready var scroll_container = $Background/MarginContainer/Rows/GameInfo/ScrollContainer
@onready var scrollbar = scroll_container.get_v_scroll_bar()
@onready var location_manager = $LocationManager
@onready var player = $Player


func _ready() -> void:
	scrollbar.changed.connect(handle_scrollbar_changed)
	
	create_response("\n".join(PackedStringArray([
		content_message,
		"\n",
		welcome_message,
		command_processor.help(),
		"---"
	])))
	
	# TODO: change this to make it not dependent on child
	var start_location = location_manager.get_child(0)
	create_response(command_processor.initialize(start_location, player))


func handle_scrollbar_changed():
	# Move scrollbar to bottom when new entry added
	scroll_container.scroll_vertical = scrollbar.max_value


func _on_user_input_text_submitted(input: String) -> void:
	# Prevent player from submitting empty inputs
	if input.is_empty(): return
	
	# Create a new entry and add to the historyh
	var history_entry = HistoryEntry.instantiate()
	var response = command_processor.process_command(input)
	history_entry.set_text(input, response)
	add_response_to_game(history_entry)


func add_response_to_game(response: Control):
	history_rows.add_child(response)
	
	# Remove oldest history entry if exceeding the limit
	if history_rows.get_child_count() > max_history_entries:
		history_rows.get_child(0).queue_free()


func create_response(response_text: String):
	var response = Response.instantiate()
	response.text = response_text
	add_response_to_game(response)
