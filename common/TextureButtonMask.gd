extends TextureButton

func _ready() -> void:
	self.texture_click_mask = BitMap.new()
	self.texture_click_mask.create_from_image_alpha(self.texture_normal.get_image())
