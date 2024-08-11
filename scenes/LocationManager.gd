extends Node


# TODO: revamp pathway naming
func _ready() -> void:
	# Market
	$Market.create_pathway_to_location($FishStall)
