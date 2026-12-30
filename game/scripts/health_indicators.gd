extends Node2D

const INK := Color("20341f")
const PAPER := Color("c4cca5")
var camera: Camera3D
var targets: Array[CourseTarget]

func _process(_delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	var scale_px: float = get_viewport_rect().size.y / camera.size
	for target: CourseTarget in targets:
		if not target.caption.visible:
			continue
		var center: Vector2 = camera.unproject_position(target.global_position + Vector3.UP * TargetArt.PLANE_HEIGHT)
		var radius: float = target.half.x * scale_px
		var fraction: float = float(target.hp) / target.initial_hp
		draw_meter_bar(center, radius, fraction)

func draw_meter_bar(center: Vector2, radius: float, fraction: float) -> void:
	var width: int = clampi(roundi(radius * 2.0), 44, 80)
	var origin: Vector2 = (center - Vector2(width * 0.5, radius + 10.0)).round()
	draw_rect(Rect2(origin, Vector2(width, 7)), INK)
	draw_rect(Rect2(origin + Vector2.ONE, Vector2(width - 2, 5)), PAPER)
	var fill: int = ceili((width - 4) * fraction)
	draw_rect(Rect2(origin + Vector2(2, 2), Vector2(fill, 3)), INK)
