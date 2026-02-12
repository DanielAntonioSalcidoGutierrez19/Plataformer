extends Path2D

var velocidad_recorrido := 0.3

func _process(delta):
	progress_ratio += delta * velocidad_recorrido
