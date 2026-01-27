extends Node2D

@export var BuildingCount := 40
@export var MinWidth := 40
@export var MaxWidth := 120
@export var MinHeight := 100
@export var MaxHeight := 400
@export var color := Color(0.2, 0.2, 0.25)
@export var MinSpacing := 50
@export var MaxSpacing := 100
@export var HeightOffset := 100

var total_width := 0

func _ready():
	generate()

func generate():
	var x := -500

	for i in BuildingCount:
		var w = randi_range(MinWidth, MaxWidth)
		var h = randi_range(MinHeight, MaxHeight)

		var rect := ColorRect.new()
		rect.color = color
		rect.size = Vector2(w, h + HeightOffset)
		rect.position = Vector2(x, -h + HeightOffset)

		add_child(rect)

		x += w + randi_range(MinSpacing, MaxSpacing)

	total_width = x
