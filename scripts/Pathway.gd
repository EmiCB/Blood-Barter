extends Resource
class_name Pathway


var first_location: Location = null
var is_first_location_locked := false

var second_location: Location = null
var is_second_location_locked := false


func get_next_location(current_location: Location) -> Location:
	if (current_location == first_location):
		return second_location
	elif (current_location == second_location):
		return first_location
	else:
		printerr("ERROR: Passed Location is not part of Pathway!")
		return null
