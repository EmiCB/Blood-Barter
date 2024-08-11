extends Node


var current_location: Location = null
var player = null


func initialize(start_location: Location, player) -> String:
	self.player = player
	return change_location(start_location)


func process_command(input: String) -> String:
	# Parse input
	var words = input.to_lower().split(" ", false)
	
	# Ensure command is not empty
	if words.is_empty(): return "ERROR: No words were parsed!"
	
	var command = words[0]
	var target = ""
	
	if words.size() > 1:
		target = words[1]
	
	match command:
		"help":
			return help()
		"trade":
			return trade(target)
		"reflect":
			return reflect()
		"go":
			return go(target)
		_:
			return "Unrecognized command - please try again."


func help():
	return "\n".join(PackedStringArray([
		"Actions you can take:",
		" > reflect",
		" > go [location]",
		" > trade [item]"
	]))


func go(target: String) -> String:
	# Reject command if no locations provided
	if target.is_empty(): 
		return "You are not sure where you want to go."
	
	# TODO: check if player attempting to go to same room
	
	# Check if going to a valid locaiton
	target = target.to_upper()
	if current_location.pathways.keys().has(target):
		var chosen_pathway: Pathway = current_location.pathways[target] 
		var change_response = change_location(chosen_pathway.get_next_location(current_location))
		return "\n".join(PackedStringArray([
			#"You go %s." %target.to_upper(),
			change_response
		]))
	else:
		return "You're not sure how to get to %s." %target.to_upper()


func trade(target: String) -> String:
	# Reject command if no item provided
	if target.is_empty(): 
		return "You offer nothing."
	
	# Check if merchant wants that item
	if (current_location.requested_item_name.is_empty()):
		return "There are no trade offers here."
		
	if (!(target.to_upper() == current_location.requested_item_name.to_upper())):
		return current_location.trade_failure_message
	
	for part in player.body:
		if target.to_upper() == part.item_name.to_upper():
			player.remove_from_body(part)
			current_location.add_item_to_location(part)
			player.add_item(current_location.items[0])
			current_location.remove_item_from_location(current_location.items[0])
			return current_location.trade_success_message
	
	return "You can't trade that."


func reflect() -> String:
	return "\n".join(PackedStringArray([
			"You take out your pocket mirror and peer into the smudged surface. It's you.",
			player.get_body_list(),
			player.get_inventory_list()
		]))


func change_location(new_location: Location) -> String:
	current_location = new_location
	return new_location.get_full_desription()
