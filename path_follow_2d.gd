extends PathFollow2D

var velocidad_mov := 0.2
var posicion_anterior := 0.0

var modo := "idle"
var tiempo_cambio := 0.0

@export var escena_proyectil: PackedScene
@export var intervalo_disparo := 2.0

var tiempo_recarga := 0.0

func _ready():
	tiempo_cambio = randf_range(1.0, 3.0)
	$Enemigo/AgentAnimatorEnemy/AnimationPlayer.play("idle")

func _process(delta):
	tiempo_cambio -= delta
	tiempo_recarga -= delta

	if modo == "idle":
		if tiempo_cambio <= 0.0:
			modo = "walk"
			tiempo_cambio = randf_range(2.0, 4.0)
			$Enemigo/AgentAnimatorEnemy/AnimationPlayer.play("caminando")

	elif modo == "walk":
		progress_ratio += velocidad_mov * delta

		if position.x < posicion_anterior:
			$Enemigo/AgentAnimatorEnemy/Sprite2D.flip_h = true
		elif position.x > posicion_anterior:
			$Enemigo/AgentAnimatorEnemy/Sprite2D.flip_h = false

		posicion_anterior = position.x

		if tiempo_cambio <= 0.0:
			modo = "idle"
			tiempo_cambio = randf_range(1.0, 3.0)
			$Enemigo/AgentAnimatorEnemy/AnimationPlayer.play("idle")

	if tiempo_recarga <= 0.0:
		disparar()
		tiempo_recarga = intervalo_disparo

func disparar():
	if escena_proyectil == null:
		return

	var proyectil = escena_proyectil.instantiate()
	$Enemigo.get_parent().add_child(proyectil)

	var direccion_lanzamiento := Vector2.RIGHT
	if $Enemigo/AgentAnimatorEnemy/Sprite2D.flip_h:
		direccion_lanzamiento = Vector2.LEFT

	proyectil.global_position = $Enemigo.global_position + direccion_lanzamiento * 48
	proyectil.direccion_mov = direccion_lanzamiento
	proyectil.creador = $Enemigo

	await get_tree().physics_frame
