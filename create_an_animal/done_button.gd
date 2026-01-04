extends TextureButton
@onready var children_cheering: AudioStreamPlayer = $"../children_cheering"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	$"../outfit_buttons".visible = false
	$"../animal_buttons".visible = false
	$"../hat_buttons".visible = false
	visible = false
	children_cheering.play()
