extends CharacterBody3D

@onready var spring_arm = $SpringArm3D
@onready var raycast = $SpringArm3D/Camera3D/RayCast3D

const VELOCIDAD = 5.0
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * 0.005)
		spring_arm.rotate_x(-event.relative.y * 0.005)
		spring_arm.rotation.x = clamp(spring_arm.rotation.x, -PI/2, PI/2)

func _physics_process(delta):
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * VELOCIDAD
		velocity.z = direction.z * VELOCIDAD
	else:
		velocity.x = move_toward(velocity.x, 0, VELOCIDAD)
		velocity.z = move_toward(velocity.z, 0, VELOCIDAD)
	move_and_slide()

	# Lógica del Raycast (Interacción)
	if raycast.is_colliding():
		var objetivo = raycast.get_collider()
		if objetivo.has_method("mirar"):
			objetivo.mirar()
