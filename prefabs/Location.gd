@tool
extends PanelContainer
class_name Location


# Expose custom variables to Inspector
@export var location_id: String = "LOCATION_ID"
@export var location_name: String = "Location Name": set = set_location_name
@export_multiline var location_description: String = "This is the description of the room.": set = set_location_description

@export_multiline var trade_success_message = ""
@export_multiline var trade_failure_message = ""

var pathways: Dictionary = {}
var items: Array = []
var requested_item_name = ""


func set_location_name(new_name: String):
	$MarginContainer/VBoxContainer/LocationName.text = new_name
	location_name = new_name
	

func set_location_description(new_description: String):
	$MarginContainer/VBoxContainer/LocationDescription.text = new_description
	location_description = new_description


func add_item_to_location(item: Item):
	items.append(item)


func remove_item_from_location(item: Item):
	items.erase(item)


func add_trade_to_location(requested_item_name: String):
	self.requested_item_name = requested_item_name.to_upper()


func is_trade_success(offered_item: Item, requested_item: Item) -> bool:
	if offered_item == requested_item:
		return true
	return false


func create_pathway_to_location(location_to_connect: Location, first_label_override = "", second_label_override = ""):
	# Create a new connection between rooms
	var pathway = Pathway.new()
	pathway.first_location = self
	pathway.second_location = location_to_connect
	
	# Handle name override
	var first_label: String = location_to_connect.location_id
	var second_label: String = location_id
	if (!first_label_override.is_empty()):
		first_label = first_label_override
	if (!second_label_override.is_empty()):
		second_label = second_label_override
	
	# Add pathway to this location and the other
	pathways[first_label.to_upper()] = pathway
	location_to_connect.pathways[second_label.to_upper()] = pathway


func get_full_desription() -> String:
	var full_description = "\n".join(PackedStringArray([
		get_location_message(),
		location_description,
		"\n",
		get_valid_items_message(),
		get_valid_pathways_message()
	]))
	return full_description


func get_location_message() -> String:
	return "[color=aqua]You are now at the " + location_name.to_upper() + "[/color]"


func get_valid_items_message() -> String:
	if items.is_empty():
		return "No visible items here."
		
	var items_list_string = ""
	for item in items:
		items_list_string += "[color=maroon]" + item.item_name + "[/color]  "
		
	return "Visible Items: " + items_list_string


func get_valid_pathways_message() -> String:
	var pathways_list_string = PackedStringArray(pathways.keys())
	return "Path Options: " + "[color=yellow]" + "  ".join(pathways_list_string) + "[/color]"
