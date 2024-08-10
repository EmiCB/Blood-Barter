@tool
extends PanelContainer
class_name Location


# Expose custom variables to Inspector
@export var location_id: String = "LOCATION_ID"
@export var location_name: String = "Location Name": set = set_location_name
@export_multiline var location_description: String = "This is the description of the room.": set = set_location_description

var exits: Dictionary = {}


func set_location_name(new_name: String):
	$MarginContainer/VBoxContainer/LocationName.text = new_name
	location_name = new_name
	

func set_location_description(new_description: String):
	$MarginContainer/VBoxContainer/LocationDescription.text = new_description
	location_description = new_description


func connect_exit(exit_name: String, location: Location):
	exits[exit_name] = location
	location.exits[location_id] = self 
