extends SceneTree

const HERO_IDS := ["landeng", "senguo", "shuangchi", "xiutuan", "shading", "momo", "xiaowei", "yaya"]

func _initialize() -> void:
	for id in HERO_IDS:
		var texture: Texture2D = load("res://assets/characters/%s_pixel_walk.png" % id)
		assert(texture != null and texture.get_size() == Vector2(128, 96), "Missing or invalid sheet: " + id)
		var image := texture.get_image()
		for row in range(3):
			for col in range(4):
				var min_x := 32
				var max_x := -1
				var max_y := -1
				for y in range(32):
					for x in range(32):
						if image.get_pixel(col * 32 + x, row * 32 + y).a >= 0.5:
							min_x = mini(min_x, x)
							max_x = maxi(max_x, x)
							max_y = maxi(max_y, y)
				assert(max_y == 29, "%s row %d frame %d has a shifted foot baseline" % [id, row, col])
				assert(absf((min_x + max_x) / 2.0 - 15.5) <= 1.0, "%s row %d frame %d is not centered" % [id, row, col])
	print("PASS: all 8 pixel sheets have centered 32x32 poses and aligned feet")
	quit()
