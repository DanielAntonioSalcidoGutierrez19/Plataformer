extends CharacterBody2D

const VELOCIDAD_MOV := 150.0
const FUERZA_SALTO := -500.0

var vivo := true

func _ready():
	$AgentAnimator/AnimationPlayer.play("idle")

func _physics_process(delta):
	if not vivo:
		return
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = FUERZA_SALTO

	var eje_horizontal = Input.get_axis("ui_left", "ui_right")

	if eje_horizontal != 0:
		velocity.x = eje_horizontal * VELOCIDAD_MOV
		
		if eje_horizontal < 0:
			$AgentAnimator/Jugador.flip_h = true
		else:
			$AgentAnimator/Jugador.flip_h = false
		
		if $AgentAnimator/AnimationPlayer.current_animation != "caminando":
			$AgentAnimator/AnimationPlayer.play("caminando")
	else:
		velocity.x = move_toward(velocity.x, 0, VELOCIDAD_MOV)
		
		if $AgentAnimator/AnimationPlayer.current_animation != "idle":
			$AgentAnimator/AnimationPlayer.play("idle")

	move_and_slide()

	if global_position.y > 700:
		eliminar_por_caida()

func eliminar_por_caida():
	if not vivo:
		return
	
	vivo = false
	velocity = Vector2.ZERO

	if has_node("CollisionShape2D"):
		$CollisionShape2D.disabled = true

	$AgentAnimator/AnimationPlayer.play("morir")
	await $AgentAnimator/AnimationPlayer.animation_finished

	queue_free()
