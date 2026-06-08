extends CharacterBody3D

const SPEED: float = 5.0
const GRAVITY: float = 9.8
const MOUSE_SENSITIVITY: float = 0.003

@onready var camera: Camera3D = $Camera3D

@export var inventory: InventoryGrid


func _populate_test_items() -> void:
	var potion: ItemData = ItemDatabase.get_item(&"health_potion")
	var success: bool = inventory.add_item(potion, 1000)
	if not success:
		print("Inventory full!")

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	call_deferred("_populate_test_items")
	

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		camera.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, -PI / 2.0, PI / 2.0)
		

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
		
	var input_dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()
	velocity.x = direction.x * SPEED
	velocity.z = direction.z * SPEED
	move_and_slide()
	
