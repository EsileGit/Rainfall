extends CanvasLayer
class_name HUD

## Scene elements
@onready var label_score: Label = %LabelScore
@onready var label_lives: Label = %LabelLives
@onready var button_start: Button = %ButtonStart
@onready var game_over_audio: AudioStreamPlayer = $GameOverAudio
@onready var panel_credits: Panel = %PanelCredits
@onready var button_credits: Button = %ButtonCredits
@onready var menu_buttons: VBoxContainer = %MenuButtons

# Menu panels type
enum MenuPanel {
	None,
	Credits,
}

# Panel to show for each menu panel type (here a dictionary is interesting to map data, 
# but the datatype is static!). If the panel was not to be referenced (in a more large scope,
# it would be the case), here we would have an @export.
@onready var panels: Dictionary[MenuPanel, Control] = {
	MenuPanel.Credits: panel_credits,
}

## Runtime
var open_panel: MenuPanel = MenuPanel.None:
	set = set_open_panel
var focus_before_panel: Control = null

signal request_start_game

## Functions
func _ready() -> void:
	button_start.pressed.connect(on_start_button_pressed)
	focus_menu()

# Gives the focus to the first "focusable" element (anticipating a title here).
func focus_menu():
	if (not menu_buttons.visible):
		return
	for child: Control in menu_buttons.get_children():
		if (child.visible and child.focus_mode != Control.FOCUS_NONE):
			child.grab_focus()
			return


func _unhandled_input(event: InputEvent):
	if (event.is_action_pressed("ui_cancel")):
		close_current_panel()
		
		
func set_open_panel(value: MenuPanel):
	# We don't want to override an existing open panel
	if (value != MenuPanel.None and open_panel == MenuPanel.None):
		print("current focus: ", get_viewport().gui_get_focus_owner())
		# Remember last focused button
		focus_before_panel = get_viewport().gui_get_focus_owner()
	open_panel = value
	
	# (Re)set all panels visibility
	for panel_type: MenuPanel in panels:
		panels[panel_type].visible = (panel_type == open_panel)


func toggle_panel(panel: MenuPanel):
	if (open_panel == panel):
		close_current_panel()
	else:
		open_panel = panel

func close_current_panel():
	if (open_panel == MenuPanel.None):
		return
		
	open_panel = MenuPanel.None
	
	# Focus the "remembered" button
	if (is_instance_valid(focus_before_panel) and focus_before_panel.is_visible_in_tree()):
		focus_before_panel.grab_focus()
	focus_before_panel = null

func update_score(new_score: int):
	label_score.text = "Score: %d" %new_score
	
func update_life(new_life: int, max_lives: int = 3):
	label_lives.text = "Lives: %d/%d" %[new_life, max_lives]
	
func on_start_button_pressed():
	menu_buttons.visible = false
	close_current_panel()
	request_start_game.emit()

func on_game_over():
	button_start.text = "Restart"
	menu_buttons.visible = true
	focus_menu()
	game_over_audio.play()


func update_display_from_game_difficulty(difficulty: GameTypes.GameDifficulty):
	label_lives.visible = difficulty == GameTypes.GameDifficulty.Life


func _on_button_credits_pressed() -> void:
	toggle_panel(MenuPanel.Credits)
