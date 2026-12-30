extends CharacterBody3D

enum states{chasing, dying, walking, idel, attacking}
var state = states.idel
func behaviour():
	match state:
		states.attacking:
			attacking()
		states.chasing:
			chasing()
		states.dying:
			dying()
		states.idel:
			idel()
		states.walking:
			walking()
func _process(delta: float) -> void:
	behaviour()
func _physics_process(delta: float) -> void:
	pass
func chasing():
	velocity = Vector3.ZERO
func walking():
	velocity = Vector3.ZERO
func idel():
	velocity = Vector3.ZERO
func dying():
	velocity = Vector3.ZERO
func attacking():
	velocity = Vector3.ZERO

func _on_attackarea_body_entered(body: Node3D) -> void:
	if body.has_method("player"):
		state = states.attacking
		print("hi")


func _on_attackarea_body_exited(body: Node3D) -> void:
	if body.has_method("player"):
		state = states.chasing
		print("bye")


func _on_chasearea_body_entered(body: Node3D) -> void:
	if body.has_method("player"):
		state = states.chasing
		print("unsafe")


func _on_chasearea_body_exited(body: Node3D) -> void:
	if body.has_mothed("player"):
		state = states.idel
		print("safe")
