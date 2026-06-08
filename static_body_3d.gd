extends StaticBody3D

@onready var malla = $MeshInstance3D
var material : StandardMaterial3D
var detectado = false

func _ready():
	# Creamos un material único para que no cambien todas las bolas a la vez
	material = StandardMaterial3D.new()
	malla.material_override = material

func _process(_delta):
	# Si el jugador nos está viendo, verde; si no, rojo
	if detectado:
		material.albedo_color = Color.GREEN
	else:
		material.albedo_color = Color.RED
	
	# Reiniciamos la detección cada frame
	detectado = false

# Esta función la llama el jugador vía Raycast
func mirar():
	detectado = true
