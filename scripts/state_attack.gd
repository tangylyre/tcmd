class_name State_Attack extends State
var attacking : bool = false

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var walk: State = $"../Walk"
@onready var idle: State = $"../Idle"
@onready var audio: AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"
@export var attack_sound : AudioStream
@export_range(1,20,0.5) var decelerate_speed : float = 5.0

@onready var hurt_box: HurtBox = $"../../Interactions/AttackHurtBox"

## What happens when the player enters this state?
func Enter()->void:
	player.UpdateAnimation("attack")
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9,1.1)
	audio.play()
	attacking = true
	await get_tree().create_timer(0.01).timeout
	
	hurt_box.monitoring = true
	pass
	
## What happens when the player exits this state
func Exit()->void:
	hurt_box.monitoring = false
	pass
	
func Process(_delta:float)->State:
	player.velocity -= player.velocity * decelerate_speed *_delta
	if attacking == false:
		if player.direction == Vector2.ZERO:
			return idle
		else:
			return walk
	return null
	
func Physics(_delta:float)->State:
	return null
	
func HandleInput(_event:InputEvent) -> State:
	return null

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	attacking = false
