extends Resource
class_name Item


@export var item_name: String = "Item Name"
@export var item_type: Types.ItemTypes = Types.ItemTypes.UNDEFINED


func initialize(item_name: String, item_type: int):
	self.item_name = item_name.to_upper()
	self.item_type = item_type
