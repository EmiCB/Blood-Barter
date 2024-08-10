extends LineEdit


func _ready() -> void:
	# Automatically select input area
	grab_focus()


func _on_text_submitted(new_text: String) -> void:
	# Clear input after player submits
	clear()
