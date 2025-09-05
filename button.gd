# Button.gd
extends Button

@export var center := Vector2(400, 300)
@export var radius := 200
@export var speed := 0.01                  # cycles per second
@export var phase := 0.0                  # radians
@export var use_global := false           # set true if the Button is under containers

var t := 0.0  # seconds running

func x_of(theta: float) -> float:
	# Example: Lissajous / ellipse-ish; swap these for your own x(t), y(t)
	return center.x + radius * cos(theta)

func y_of(theta: float) -> float:
	return center.y + radius * sin(theta)

func _process(delta: float) -> void:
	t += delta
	var theta := TAU * speed * t   # θ grows with time; TAU = 2π
	var p := Vector2(x_of(theta), y_of(theta))

	if use_global:
		global_position = p
	else:
		position = p
