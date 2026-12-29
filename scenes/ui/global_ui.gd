extends CanvasLayer

@onready var hud: Control = $HUD
@onready var notification_panel: PanelContainer = $HUD/NotificationPanel
@onready var notification_label: Label = $HUD/NotificationPanel/MarginContainer/NotificationLabel
@onready var objectives_label: Label = $HUD/ObjectivePanel/MarginContainer/VBoxContainer/ObjectivesLabel
@onready var progress_bar: ProgressBar = $HUD/NotificationPanel/ProgressBar
@onready var timer: Timer = $Timer
@onready var score: Label = $HUD/ScorePanel/MarginContainer/Score
var dialogue_array: Array = []

func _ready():
	ScoreManager.score_changed.connect(_on_score_changed)
	score.text = "Score: " + str(ScoreManager.score)

	notification_panel.hide()
	
func _unhandled_input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_H:
			toggle_hud()
		if event.pressed and event.keycode == KEY_L:
			dialogue_show(3.0, "Unkown voice: You must find the gems.")
		if event.pressed and event.keycode == KEY_P:
			dialogue_queue(3.0, "UEWAHiheuaw")
			dialogue_queue(3.0, "UEWAHihawdawdwdeuaw")
			dialogue_queue(3.0, "UEWAHiwdadawheuaw")
			dialogue_initiate()
		if event.pressed and event.keycode == KEY_G:
			objective_update("Find key 1/2 \n Rescue humans (optional) 1/3")

func _process(_delta: float) -> void:
	if notification_panel.visible:
		progress_bar.value = timer.time_left

func toggle_hud():
	hud.visible = !hud.visible

func dialogue_show(time: float, text: String):
	notification_label.text = text
	notification_panel.show()
	progress_bar.max_value = time
	timer.start(time)

# ChatGPT
func dialogue_queue(time: float, text: String):
	dialogue_array.append({
		"time": time,
		"text": text 
		})

func dialogue_initiate():
	if not dialogue_array.is_empty():
		var dialogue = dialogue_array.pop_front()
		dialogue_show(dialogue["time"], dialogue["text"])

func objective_update(objectives: String):
	objectives_label.text = objectives

# signal, gets called when timer reaches 0
func _on_timer_timeout() -> void:
	notification_label.text = ""
	notification_panel.hide()
	dialogue_initiate()

func _on_score_changed(new_score: int):
	score.text = "Score: " + str(new_score)
