class_name State_Walk extends State

@export var move_speed: float = 100.0

@onready var idle: State_Idle = $"../Idle"
@onready var attack: State_Attack = $"../Attack"



## What happends when the player enters this State
func Enter() -> void:
	doudou.UpdateAnimation("walk")
	pass
	
## What happends when the player leaves this State
func Exit() -> void:
	pass

## What happends when the player is processing
func Process(_delta: float) -> State:
	if doudou.direction == Vector2.ZERO:
		return idle
	doudou.velocity = doudou.direction * move_speed

	if doudou.SetDirection():
		doudou.UpdateAnimation("walk")

	return null

## What happends when the player is physics processing
func Physics(_delta: float) -> State:
	return null

## What happends when the player is handling input
func HandleInput(event: InputEvent) -> State:
	if event.is_action_pressed('attack'):
		return attack
	return null
