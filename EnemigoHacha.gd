extends CharacterBody2D

@export var intervalo_ataque := 2.0
@export var puntos_vida := 3

var objetivo_detectado := false

@onready var temporizador: Timer = $TimerAtaque
@onready var punto_disparo: Marker2D = $PuntoAtaque
@onready var zona_vision: Area2D = $AreaDeteccion
@onready var sprite_enemigo: Sprite2D = $AgentAnimatorEnemy/Sprite2D
@onready var animador: AnimationPlayer = $AgentAnimatorEnemy/AnimationPlayer

var escena_proyectil := preload("res://Ataque.tscn")

func _ready():
	temporizador.wait_time = intervalo_ataque
	temporizador.one_shot = false
	temporizador.start()
	temporizador.timeout.connect(_realizar_ataque)

	zona_vision.body_entered.connect(_jugador_detectado)
	zona_vision.body_exited.connect(_jugador_perdido)

	animador.play("idle")

func _realizar_ataque():
	if not objetivo_detectado:
		return

	var proyectil = escena_proyectil.instantiate()
	get_parent().add_child(proyectil)
	proyectil.global_position = punto_disparo.global_position

	var lista_jugadores = get_tree().get_nodes_in_group("Jugador")
	if lista_jugadores.size() == 0:
		return

	var dir = (lista_jugadores[0].global_position - punto_disparo.global_position).normalized()
	proyectil.direccion_mov = dir

	animador.play("atacar")

func _jugador_detectado(cuerpo):
	if cuerpo.is_in_group("Jugador"):
		objetivo_detectado = true

func _jugador_perdido(cuerpo):
	if cuerpo.is_in_group("Jugador"):
		objetivo_detectado = false

func aplicar_dano(valor: int):
	puntos_vida -= valor
	if puntos_vida <= 0:
		queue_free()
