extends PanelContainer
class_name Location


# Expose custom variables to Inspector
@export var location_id = "LOCATION_ID"
@export var location_name = "Location Name"
@export_multiline var location_description = "This is the description of the room."

var exits: Dictionary = {}


func connect_exit(exit_name: String, location: Location):
	exits[exit_name] = location
	location.exits[location_id] = self 
