class_name PickupItem2D
extends Area2D

@export var item: ItemData
@export var quantity: int = 1
@export var inventory: InventoryGrid

@onready var item_sprite: Sprite2D = $ItemSprite
@onready var prompt_label: Label = $PromptLabel

var _player_nearby: bool = false

func _ready() -> void:
	if item != null:
		item_sprite.texture = item.icon
		prompt_label.text = "Press F to Pick Up " + item.display_name
		body_entered.connect(_on_body_entered)
		body_exited.connect(_on_body_exited)
		
		
func _unhandled_input(event: InputEvent) -> void:
	if not _player_nearby:
		return
	if event.is_action_pressed("interact"):
		if inventory.add_item(item, quantity):
			queue_free()
		
func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		_player_nearby = true
		prompt_label.visible = true
		
		
func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		_player_nearby = false
		prompt_label.visible = false
