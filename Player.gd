extends CharacterBody3D

# 🔹 Constantes
const SPEED = 5.0
const JUMP_VELOCITY = 4.5

# 🔹 Variables pour la caméra
var rotation_vertical = 0.0
var mouse_sensitivity = 0.2  # Ajustable

func _ready():
	# Capture la souris pour FPS
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta: float) -> void:
	# Gravité
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Saut
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Récupération des inputs
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	
	if input_dir.length() > 0:
		# Transforme Vector2 input en Vector3 et applique la rotation du Player
		var direction = Vector3(input_dir.x, 0, input_dir.y).normalized()
		direction = transform.basis * direction  # 🔹 applique rotation Player
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		# Décélération si aucune touche
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	# Appliquer le mouvement
	move_and_slide()

func _input(event):
	if event is InputEventMouseMotion:
		# Rotation horizontale Player (gauche/droite)
		rotation.y -= deg_to_rad(event.relative.x * mouse_sensitivity)

		# Rotation verticale caméra (haut/bas)
		rotation_vertical -= event.relative.y * mouse_sensitivity
		rotation_vertical = clamp(rotation_vertical, -90, 90)
		$Camera3D.rotation_degrees.x = rotation_vertical
