extends Node


# TODO: revamp pathway naming
func _ready() -> void:
	# Start / Main Menu
	$Start.create_pathway_to_location($Market)
	
	# Market
	$Market.create_pathway_to_location($FishStall)
	
	# Fish Stall
	$FishStall.create_pathway_to_location($Crowd)
	$FishStall.create_pathway_to_location($Stalls, "", "leave")
	
	# Misc. Stalls
	$Stalls.create_pathway_to_location($Crowd)
	
	# Crowd
	$Crowd.create_pathway_to_location($Alley, "forward")
	
	# Alley
	$Alley.create_pathway_to_location($RingShop, "look")

	# Ring Shop
	var ring = Item.new()
	ring.initialize("Ring", Types.ItemTypes.TRADE)
	$RingShop.add_item_to_location(ring)
