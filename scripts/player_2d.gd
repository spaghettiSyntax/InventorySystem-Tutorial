extends CharacterBody2D

const SPEED: float = 200.0

@export var inventory: InventoryGrid


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()


func _ready() -> void:
	call_deferred("_populate_test_items")


func _populate_test_items() -> void:
	var potion: ItemData = ItemDatabase.get_item(&"health_potion")
	var success: bool = inventory.add_item(potion, 1)
	if not success:
		print("Inventory full!")
