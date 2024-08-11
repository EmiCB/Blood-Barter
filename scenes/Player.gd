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
	
	return "You have: " + ",".join(PackedStringArray(inventory))


func add_to_body(item: Item):
	body.append(item)


func remove_from_body(item: Item):
	body.erase(item)


func get_body_list() -> String:
	if inventory.is_empty():
		return "You have nothing left."
	
	return "Reflection: " + ",".join(PackedStringArray(inventory))
