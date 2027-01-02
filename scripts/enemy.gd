extends CharacterBody3D
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@onready var animation_player: AnimationPlayer = $GobelinExport/AnimationPlayer
@onready var dealdamageaudio: AudioStreamPlayer = $dealdamageaudio
@onready var hurtaudio: AudioStreamPlayer = $hurtaudio

enum states{chasing, dying, walking, idel, attacking}
var state = states.idel
var speed = 2.0
var accr = 10.0
var gravity = 20.0
var current_health = 20
var target = null
var damage = 10.0
func behaviour(delta):
	match state:
		states.attacking:
			attacking()
		states.chasing:
			chasing(delta)
		states.dying:
			dying()
		states.idel:
			idel()
		states.walking:
			walking()
func _process(delta: float) -> void:
	if current_health <= 0:
		state = states.dying
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	behaviour(delta)
	move_and_slide()
	
func chasing(delta):
	
	animation_player.play("Walk")
	navigation_agent_3d.target_position = target.global_position
	var direction = (navigation_agent_3d.get_next_path_position() - global_position)
	direction.y = 0
	direction = direction.normalized()
	velocity = velocity.lerp(direction * speed , accr * delta)
	look_at(Vector3(target.global_position.x, global_position.y, target.global_position.z),Vector3.UP,true)
	move_and_slide()
func walking():
	velocity = Vector3(0,velocity.y,0)
	animation_player.play("Walk")
func idel():
	velocity = Vector3(0,velocity.y,0)
	animation_player.play("Idle")
func dying():
	velocity = Vector3(0,velocity.y,0)
	animation_player.play("Die")
func attacking():
	velocity = Vector3(0,velocity.y,0)
	animation_player.play("Punch")
func dealdamage():
	dealdamageaudio.play()
	target.current_health -= damage
func loot():
	target.gold += 10
func _on_attackarea_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and state != states.dying:
		state = states.attacking
		


func _on_attackarea_body_exited(body: Node3D) -> void:
	if body.is_in_group("player") and state != states.dying:
		state = states.chasing
		


func _on_chasearea_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and state != states.dying:
		target = body
		state = states.chasing
		


func _on_chasearea_body_exited(body: Node3D) -> void:
	if body.is_in_group("player") and state != states.dying:
		target = null
		state = states.idel
		
