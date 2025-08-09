class_name State_Attack extends State

@export var attack_sound: AudioStream
@export_range(1,20,0.5) var decelerate_speed: float = 5.0

@onready var idle: State_Idle = $"../Idle"
@onready var walk: State_Walk = $"../Walk"
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var animation_attack: AnimationPlayer = $"../../Sprite2D/AttackEffectSprite/AnimationPlayer"
@onready var audio: AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"
@onready var attack_hurt_box: HurtBox = %AttackHurtBox


var attacking:bool = false


## What happends when the player enters this State
func Enter() -> void:
	doudou.UpdateAnimation("attack")
	animation_attack.play("attack_"+doudou.AnimDirection())
	animation_player.animation_finished.connect(EndAttack)
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9,1.1)
	audio.play()
	attacking = true
	await get_tree().create_timer(0.075).timeout
	attack_hurt_box.monitoring = true
	pass
	
## What happends when the player leaves this State
func Exit() -> void:
	animation_player.animation_finished.disconnect(EndAttack)
	attacking = false
	attack_hurt_box.monitoring = false
	pass

## What happends when the player is processing
func Process(delta: float) -> State:
	doudou.velocity -= doudou.velocity * decelerate_speed * delta
	if attacking == false:
		if doudou.direction == Vector2.ZERO:
			return idle
		else:
			return walk
	return null

## What happends when the player is physics processing
func Physics(_delta: float) -> State:
	return null

## What happends when the player is handling input
func HandleInput(_event: InputEvent) -> State:
	return null
	
func EndAttack(_newAnimName:String) -> void:
	attacking = false
