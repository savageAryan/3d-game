extends Node3D
@export var ememy :PackedScene
@onready var timer: Timer = $Timer
var timestarted = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_child_count() <= 1 and !timestarted:
		timer.start()
		timestarted = true


func _on_timer_timeout() -> void:
	var enemy_ins = ememy.instantiate()
	add_child(enemy_ins)
	timestarted = false
