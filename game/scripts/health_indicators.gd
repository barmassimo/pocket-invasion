extends Node2D

const INK := Color("20341f")
const PAPER := Color("c4cca5")
const FONT: Font = preload("res://assets/fonts/share-tech-mono/ShareTechMono-Regular.ttf")
const NUMBER_SIZE: int = 12
const GAP: int = 3
const MIN_BAR: int = 7
var camera: Camera3D
var targets: Array[CourseTarget]

func _process(_delta: float) -> void:
	queue_redraw()

static func row_width(radius: float, digits: int) -> int:
	# Leave room for the numeral outline inside the hull's horizontal bounds.
	return maxi(MIN_BAR + GAP + digits, mini(90, floori(radius * 2.0) - 4))

func _draw() -> void:
	var scale_px: float = get_viewport_rect().size.y / camera.size
	# The viewport transform includes canvas_items stretch at fractional window scales.
	var viewport: Transform2D = get_viewport_transform()
	var inverse: Transform2D = viewport.affine_inverse()
	var pixels: Vector2 = viewport.get_scale()
	# Rasterize at the final pixel size. Keep oversampling at 1 for both passes.
	var font_px: int = maxi(1, roundi(NUMBER_SIZE * pixels.y))
	var outline_px: int = maxi(1, roundi(3 * pixels.y))
	draw_set_transform_matrix(inverse)
	for target: CourseTarget in targets:
		if not target.reward_caption.visible:
			continue
		var center: Vector2 = camera.unproject_position(target.global_position + Vector3.UP * TargetArt.PLANE_HEIGHT)
		var radius: float = target.half.x * scale_px
		var digits: int = ceili(FONT.get_string_size(str(target.initial_hp), HORIZONTAL_ALIGNMENT_LEFT, -1, font_px).x / pixels.x)
		var total: int = row_width(radius, digits)
		var width: int = total - GAP - digits
		var anchor := center - Vector2(total * 0.5, radius + 12.0)
		var origin: Vector2 = (viewport * anchor).round()
		draw_meter_bar(origin, width, float(target.hp) / target.initial_hp, pixels)
		var baseline: Vector2 = origin + (Vector2(width + GAP, 8) * pixels).round()
		var value: String = str(target.hp)
		draw_string_outline(FONT, baseline, value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_px,
			outline_px, PAPER, 0, TextServer.DIRECTION_LTR, TextServer.ORIENTATION_HORIZONTAL, 1.0)
		draw_string(FONT, baseline, value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_px,
			INK, 0, TextServer.DIRECTION_LTR, TextServer.ORIENTATION_HORIZONTAL, 1.0)

func draw_meter_bar(origin: Vector2, width: int, fraction: float, pixels: Vector2) -> void:
	# Round dimensions independently of position so motion cannot change the ink pattern.
	var size: Vector2 = (Vector2(width, 7) * pixels).round().max(Vector2(5, 5))
	var border: Vector2 = pixels.round().max(Vector2.ONE)
	var inset: Vector2 = (pixels * 2.0).round().max(border + Vector2.ONE)
	var fill: Vector2 = size - inset * 2.0
	fill.x = ceilf(fill.x * fraction)
	draw_rect(Rect2(origin, size), INK)
	draw_rect(Rect2(origin + border, size - border * 2.0), PAPER)
	draw_rect(Rect2(origin + inset, fill), INK)
