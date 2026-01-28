extends Node


var inventory: Array = []
var body: Array = []


func add_item(item: Item):
	inventory.append(item)


func remove_item(item: Item):
	inventory.erase(item)


func get_inventory_list() -> String:
	if inventory.is_empty():
		return "You aren't carrying anything."
		
	var item_string = ""
	for item in inventory:
		item_string += item.item_name + "  "
	
	return "You have: [color=maroon]" + item_string + "[/color]"


func add_to_body(item: Item):
	body.append(item)


func remove_from_body(item: Item):
	body.erase(item)


func get_body_list() -> String:
	if body.is_empty():
		return "[shake rate=5 level=10]You have nothing left.[/shake]"
	
	var item_string = ""
	for item in body:
		item_string += item.item_name + "  "
	
	return "Your reflection shows: [color=maroon]" + item_string + "[/color]"


func initialize_body():
	# Make body parts
	var hair = Item.new()
	hair.initialize("Hair", Types.ItemTypes.BODY)
	add_to_body(hair)
	
	var teeth = Item.new()
	teeth.initialize("Smile", Types.ItemTypes.BODY)
	add_to_body(teeth)
