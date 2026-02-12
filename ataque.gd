extends Area2D

@export var velocidad_proyectil := 250.0
@export var rango_maximo := 300.0

var direccion_mov := Vector2.ZERO
var punto_inicio := Vector2.ZERO
var creador: Node2D  

@onready var colision := $CollisionShape2D

func _ready():
	await get_tree().physics_frame
	punto_inicio = global_position

	colision.disabled = true
	await get_tree().physics_frame
	colision.disabled = false

	body_entered.connect(_al_colisionar)

func _physics_process(delta):
	global_position += direccion_mov * velocidad_proyectil * delta
	rotation += 6 * delta

	var distancia_actual = punto_inicio.distance_to(global_position)

	if distancia_actual >= rango_maximo:
		queue_free()

func _al_colisionar(objeto):
	if objeto == creador:
		return

	if objeto.is_in_group("jugador"):
		if objeto.has_method("morir_por_caida"):
			objeto.morir_por_caida()
		else:
			objeto.queue_free()

	queue_free()
