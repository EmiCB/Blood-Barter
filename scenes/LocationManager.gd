extends Node


func _ready() -> void:
	$Market.connect_exit($FishStall.location_id, $FishStall)
	pass
