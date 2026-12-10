extends Control
@onready var onscreen: RichTextLabel = $onscreen

signal boot_finished()

var Redaction50 = load("res://assets/fonts/Redaction50-Regular.ttf")
var bootlogText = """Booting SeanceOS...
SEANCE_OS BIOS v2.04
Initializing hardware...
Checking memory........ [color=green]OK[/color]
Loading kernel......... [color=green]OK[/color]
Mounting filesystem.... [color=green]OK[/color]
Starting processes...
PID     PROCESS
0001     [color=#FFBF00][UNKNOWN][/color]
0002     kernel
0003     firewall
0004     ...
[color=red]WARNING: PROCESS 0001 IS UNRESPONSIVE[/color]
[color=red]WARNING: UNRECOGNIZED SYSTEM PROCESS[/color]"""

# Called when the node enters the scene tree for the first time.
var _skip_requested := false
var _boot_done := false

func _ready() -> void:
	onscreen.bbcode_enabled = true
	onscreen.clear()
	if Redaction50:
		onscreen.add_theme_font_override("normal_font", Redaction50)
	var out := ""
	var in_tag := false
	
	for c in bootlogText:
		if _skip_requested or not is_inside_tree():
			break
		if(c == "\n"):
			onscreen.append_text(out + "\n")
			out = ""
			await get_tree().create_timer(randf_range(0.2,0.8)).timeout
		elif(c == " "):
			onscreen.append_text(out)
			out = " "
			await get_tree().create_timer(0.15).timeout
		elif(c == "["):
			in_tag = true
			out += c
		elif(c == "]"):
			in_tag = false
			out += c
		elif(in_tag):
			out += c
		else:
			out += c
			onscreen.append_text(out)
			out = ""
			await get_tree().create_timer(0.03).timeout
	if _skip_requested:
		return
	if out != "" and is_inside_tree():
		onscreen.append_text(out)
		
	await _finish_boot()

func _unhandled_input(event: InputEvent) -> void:
	print("clicked")
	if _boot_done or _skip_requested:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_skip_requested = true
		onscreen.clear()
		onscreen.append_text(bootlogText)
		_finish_boot()
func _finish_boot() -> void:
	if _boot_done:
		return
	_boot_done = true
	await get_tree().create_timer(1.0).timeout
	if is_inside_tree():
		boot_finished.emit()
