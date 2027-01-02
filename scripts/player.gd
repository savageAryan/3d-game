extends CharacterBody3D

@onready var camera_3d = $Camera3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var healthbar: TextureProgressBar = $hud/healthbar
@onready var hp: Label = $hud/hp
@onready var color_rect: ColorRect = $"../CanvasLayer/ColorRect"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var goldlabel: Label = $hud/goldlabel
var current_health = 50.0
var gold = 20
const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var target = []
var damage = 10
@onready var enemyhurt: AudioStreamPlayer = $enemyhurt

var senstivity = 0.003
func die():
	color_rect.visible = true
	var die_tween = get_tree().create_tween()
	die_tween.tween_property(color_rect,"modulate",Color(0.78, 0.0, 0.0, 0.722),4)
	animation_player.play("die")
	self.set_physics_process(false)
func playeraudio():
	audio_stream_player.play()
func _process(delta: float) -> void:
	if current_health <= 0:
		die()
	attack()
	if Input.is_action_just_pressed("escape"):
		get_tree().quit()
func health_uPDATE():
	healthbar.value = current_health
	goldlabel.text = str(gold)
	hp.text = str(current_health)
func _ready() -> void:
	health_uPDATE()
	camera_3d.current = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func attack():
	if Input.is_action_just_pressed("leftclick"):
		
		animation_player.play("swordswing")
func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("f5"):
		if camera_3d == $Camera3D:
			camera_3d = $head
			$head/thirdpersoncam.current = true
		else:
			camera_3d = $Camera3D
			camera_3d.current = true
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * senstivity)
		camera_3d.rotate_x(-event.relative.y * senstivity)
		camera_3d.rotation.x = clamp(camera_3d.rotation.x, deg_to_rad(-60), deg_to_rad(70))
func deal_damage():
	
	print("hit")
	for enemies in target:
		enemyhurt.play()
		var direction = (enemies.global_position - global_position).normalized()
		print(direction)
		enemies.velocity.x += 20 * (-direction.x)
		enemies.velocity.y += 5 
		enemies.current_health -= damage
		print("damage")
func _physics_process(delta: float) -> void:
	health_uPDATE()
	attack()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _on_attackzone_body_entered(body: Node3D) -> void:
	if body.is_in_group("enemy"):
		print("kill")
		target.append(body)


func _on_attackzone_body_exited(body: Node3D) -> void:
	if body.is_in_group("enemy"):
		print("nose")
		target.erase(body)
func dead():
	get_tree().change_scene_to_file("res://scenes/node_2d.tscn")
