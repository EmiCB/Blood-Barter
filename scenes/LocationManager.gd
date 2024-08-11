extends Node


# TODO: revamp pathway naming
func _ready() -> void:
	# Make items
	var key = Item.new()
	key.initialize("Key", Types.ItemTypes.UNDEFINED)
	
	# Market
	$Market.create_pathway_to_location($FishStall)
