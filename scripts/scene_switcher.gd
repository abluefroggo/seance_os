extends Control

@onready var boot_sequence = $BootSequence
@onready var main_menu = $MainMenu
@onready var gameplay_screen = $GamePlayScreen
@onready var desktop = $Desktop
@onready var flash = $Flash


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_menu.visible = false
	gameplay_screen.visible = false
	desktop.visible = false
	flash.visible = false
	boot_sequence.visible = true
	boot_sequence.boot_finished.connect(_on_boot_finished)
	gameplay_screen.goto_desktop.connect(_goto_desktop)
	
func _flash(color: Color = Color.WHITE, duration: float = 0.1) -> void:
	flash.visible = true
	flash.modulate = color
	var tween = create_tween()
	tween.tween_property(flash, "modulate:a", 0.0, duration)
	tween.tween_callback(func(): flash.visible = false)
func _on_boot_finished() -> void:
	_flash(Color.WEB_GRAY, 1.0)
	boot_sequence.visible = false
	gameplay_screen.visible = true
func _goto_desktop() -> void:
	_flash(Color.WHITE, 1.0)
	gameplay_screen.visible = false
	desktop.visible = true
