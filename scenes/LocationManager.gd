extends Node


func _ready() -> void:
	# Market
	$Market.connect_exit($FishStall.location_id, $FishStall)
