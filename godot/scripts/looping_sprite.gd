class_name LoopingSprite
extends Sprite2D
## A looping frame animation at 60 fps: the ending's vortex and hearts.
## Port of completion.py's AnimatedBase.
##
## The frames are big (90 of them, about 95 MB between the two animations once
## decoded), so they are loaded only while the ending plays (`restart()`) and
## let go when it ends (`release()`). In a browser every other frame is used:
## Edge on an Xbox closes a tab that holds too much memory.

const FPS := 60.0
const ASSET_SCALE := 1.0 / 3.0

var _tag: String
var _count: int
var _frames: Array[Texture2D] = []
var _frame := 0
var _clock := 0.0


## tag: "vortex" or "hearts"; frames are res://assets/<tag>/<tag>00.png and on.
func _init(tag: String, count: int) -> void:
	_tag = tag
	_count = count
	scale = Vector2(ASSET_SCALE, ASSET_SCALE)
	visible = false


## Frames loaded: every one, or every other one in a browser.
func step() -> int:
	return 2 if OS.has_feature("web") else 1


func loaded() -> bool:
	return not _frames.is_empty()


func _load_frames() -> void:
	if loaded():
		return
	for i in range(0, _count, step()):
		_frames.append(load("res://assets/%s/%s%02d.png" % [_tag, _tag, i]))
	# The original anchors at (0.5, 0.35) in its y-up space: 35% up from the
	# bottom edge, which is 15% below the centre.
	offset = Vector2(0, -0.15 * _frames[0].get_height())


func restart() -> void:
	_load_frames()
	_frame = 0
	_clock = 0.0
	texture = _frames[0]


## Lets the frames go until the next restart().
func release() -> void:
	visible = false
	texture = null
	_frames.clear()


func advance(delta: float) -> void:
	if not loaded():
		restart()
	var tick := step() / FPS
	_clock += delta
	while _clock >= tick:
		_clock -= tick
		_frame = (_frame + 1) % _frames.size()
	texture = _frames[_frame]
