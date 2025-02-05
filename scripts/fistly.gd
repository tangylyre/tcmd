class_name fistly extends Node2D
@onready var text_edit: TextEdit = $TextEdit
@onready var audio: AudioStreamPlayer2D = $Audio/AudioStreamPlayer2D

@export var hit_sound : AudioStream
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$HitBox.Damaged.connect(TakeDamage)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func TakeDamage(_damage : int) -> void:
	#queue_free()
	text_edit.visible = true
	audio.stream = hit_sound
	audio.pitch_scale = randf_range(0.7,1.9)
	audio.play()
	await get_tree().create_timer(0.5).timeout
	text_edit.visible = false
	pass
