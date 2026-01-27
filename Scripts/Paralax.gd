extends Node2D


@export var ParalaxFar := 0.2
@export var ParalaxMid := 0.3
@export var ParalaxNear := 0.5

var FarNode
var MidNode
var NearNode

var Camera

func _ready() -> void:
	FarNode = get_child(0)
	MidNode = get_child(1)
	NearNode = get_child(2)
	Camera = get_tree().current_scene.get_node("Camera2D")


func _process(delta: float) -> void:
	FarNode.position = Camera.position * ParalaxFar
	MidNode.position = Camera.position * ParalaxMid
	NearNode.position = Camera.position * ParalaxNear
