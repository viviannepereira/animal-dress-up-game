extends Sprite2D

@onready var background_music: AudioStreamPlayer = $"../background_music"
@onready var button_press: AudioStreamPlayer = $"../button_press"
@onready var bark: AudioStreamPlayer = $bark
@onready var meow: AudioStreamPlayer = $meow
@onready var neigh: AudioStreamPlayer = $neigh
var dog = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 1.png")
var cat = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 2.png")
var horse = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 3.png")
var outfit1 = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 7.png")
var outfit2 = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 8.png")
var outfit3 = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 9 (2).png")
var hat1 = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 4.png")
var hat2 = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 5.png")
var hat3 = preload("res://Animal game-20250807T174844Z-1-001/Animal game/UntitledArtwork1 - Layer 6.png")

var hats = [hat1, hat2, hat3]
var animal = [dog, cat, horse]
var outfit = [outfit1, outfit2, outfit3]
var current_hat = 0
var current_animal = 0
var current_outfit = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	background_music.play()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# choose hat
func _on_hat_right_button_pressed() -> void:
	current_hat = right_button(current_hat, hats, "hat")

func _on_hat_left_button_pressed() -> void:
	current_hat = left_button(current_hat, hats, "hat")

# choose animal
func _on_animal_left_button_pressed() -> void:
	current_animal = left_button(current_animal, animal, "animal")

func _on_animal_right_button_pressed() -> void:
	current_animal = right_button(current_animal, animal, "animal")

# choose outfit
func _on_outfit_right_button_pressed() -> void:
	current_outfit = right_button(current_outfit, outfit, "outfit")

func _on_outfit_left_button_pressed() -> void:
	current_outfit = left_button(current_outfit, outfit, "outfit")


func left_button(current, array, type) -> int:
	button_press.play()
	if current == 0:
		current = 2
	else:
		current -= 1
	
	if type == "animal":
		texture = array[current]
	elif type == "hat":
		$"../Hat".texture = array[current]
	elif type == "outfit":
		$"../Outfit".texture = array[current]
	return current
	
func right_button(current, array, type) -> int:
	button_press.play()
	if current < 2:
		current += 1
	else:
		current = 0
	if type == "animal":
		texture = array[current]
	elif type == "hat":
		$"../Hat".texture = array[current]
	elif type == "outfit":
		$"../Outfit".texture = array[current]
	return current

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			if animal[current_animal] == dog:
				bark.play()
			elif animal[current_animal] == cat:
				meow.play()
			elif animal[current_animal] == horse:
				neigh.play()
