@tool
extends PanelContainer
class_name Location


# Expose custom variables to Inspector
@export var location_id: String = "LOCATION_ID"
@export var location_name: String = "Location Name": set = set_location_name
@export_multiline var location_description: String = "This is the description of the room.": set = set_location_description

var pathways: Dictionary = {}


func set_location_name(new_name: String):
	$MarginContainer/VBoxContainer/LocationName.text = new_name
	location_name = new_name
	

func set_location_description(new_description: String):
	$MarginContainer/VBoxContainer/LocationDescription.text = new_description
	location_description = new_description


func create_pathway_to_location(location_to_connect: Location):
	# Create a new connection between rooms
	var pathway = Pathway.new()
	pathway.first_location = self
	pathway.second_location = location_to_connect
	
	# Add pathway to this location and the other
	pathways[location_to_connect.location_id.to_upper()] = pathway
	location_to_connect.pathways[location_id.to_upper()] = pathway
